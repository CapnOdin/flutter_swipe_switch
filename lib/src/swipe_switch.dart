import 'package:material_ui/material_ui.dart';

class SwipeSwitch extends StatefulWidget {
	final Widget child;
	final Widget? thumb;

	final bool value;

	final Color? activeThumbColor;
	final Color? inactiveThumbColor;
	final EdgeInsets thumbPadding;

	final Color? activeFollowerColor;
	final Color? inactiveFollowerColor;
	final EdgeInsets? followerPadding;

	final Color? activeTrackColor;
	final Color? inactiveTrackColor;
	final EdgeInsets trackPadding;

	final BorderRadius? borderRadius;

	final double width;
	final double height;

	final bool enabled;

	final double elevationThumb;
	final double elevationFollower;
	final double elevationTrack;

	final VoidCallback? onSwipeStart;
	final ValueChanged<bool>? onSwipe;
	final VoidCallback? onSwipeEnd;

	final Duration duration;

	const SwipeSwitch({
		super.key,
		required this.value,
		required this.child,
		this.thumb,
		this.activeThumbColor,
		this.inactiveThumbColor,
		this.thumbPadding = EdgeInsets.zero,
		this.activeFollowerColor,
		this.inactiveFollowerColor,
		this.followerPadding,
		this.activeTrackColor,
		this.inactiveTrackColor,
		this.trackPadding = EdgeInsets.zero,
		this.borderRadius,
		this.width = double.infinity,
		this.height = 50,
		this.enabled = true,
		this.elevationThumb = 0,
		this.elevationFollower = 0,
		this.elevationTrack = 0,
		this.onSwipeStart,
		this.onSwipe,
		this.onSwipeEnd,
		this.duration = const Duration(milliseconds: 250),
	}) : assert(elevationThumb >= 0.0), assert(elevationFollower >= 0.0), assert(elevationTrack >= 0.0);

	@override
	State<SwipeSwitch> createState() => SwipeState();
}

class SwipeState extends State<SwipeSwitch> with TickerProviderStateMixin {
	late AnimationController swipeAnimationController;
	late AnimationController expandAnimationController;
	
	late bool toggle;
	bool swiped = false;

	@override
	void initState() {
		_initAnimationControllers();
		toggle = widget.value;
		super.initState();
	}

	void _initAnimationControllers() {
		swipeAnimationController = AnimationController(
			vsync: this,
			duration: widget.duration,
			lowerBound: 0,
			upperBound: 1,
			value: 0,
		);
		expandAnimationController = AnimationController(
			vsync: this,
			duration: widget.duration,
			lowerBound: 0,
			upperBound: 1,
			value: 0,
		);
	}

	@override
	void didUpdateWidget(covariant SwipeSwitch oldWidget) {
		if(oldWidget.duration != widget.duration) {
			_initAnimationControllers();
		}
		if(oldWidget.value != widget.value) {
			toggle = widget.value;
			_resetAnimation();
		}
		super.didUpdateWidget(oldWidget);
	}

	@override
	void dispose() {
		swipeAnimationController.dispose();
		expandAnimationController.dispose();
		super.dispose();
	}

	@override
	Widget build(BuildContext context) {
		return SizedBox(
			width: widget.width,
			height: widget.height,
			child: LayoutBuilder(
				builder: (context, constraints) {
					return Stack(
						clipBehavior: Clip.none,
						children: [
							_buildTrack(context, constraints),
							_buildFollower(context, constraints),
							_buildThumb(context, constraints),
						],
					);
				},
			),
		);
	}

	Widget _buildTrack(BuildContext context, BoxConstraints constraints) {
		final ThemeData theme = Theme.of(context);

		final trackColor = widget.enabled
			? widget.activeTrackColor ?? theme.colorScheme.surface
			: widget.inactiveTrackColor ?? theme.disabledColor;

		final borderRadius = widget.borderRadius ?? BorderRadius.circular(150);
		final elevationTrack = widget.enabled ? widget.elevationTrack : 0.0;

		return Padding(
			padding: widget.trackPadding,
			child: Material(
				elevation: elevationTrack,
				borderRadius: borderRadius,
				clipBehavior: Clip.antiAlias,
				color: trackColor,
				child: Container(
					width: constraints.maxWidth,
					height: widget.height,
					decoration: BoxDecoration(
						borderRadius: borderRadius,
					),
					clipBehavior: Clip.antiAlias,
					alignment: Alignment.center,
					child: widget.child,
				),
			),
		);
	}

	Widget _buildFollower(BuildContext context, BoxConstraints constraints) {
		final ThemeData theme = Theme.of(context);

		final followerPadding = widget.followerPadding ?? widget.trackPadding;

		final followerColor = widget.enabled
			? widget.activeFollowerColor ?? widget.activeThumbColor ?? theme.colorScheme.secondary
			: widget.inactiveFollowerColor ?? widget.inactiveThumbColor ?? theme.disabledColor;

		final borderRadius = widget.borderRadius ?? BorderRadius.circular(150);
		final elevationTrack = widget.enabled ? widget.elevationTrack : 0.0;

		return Padding(
			padding: followerPadding,
			child: Material(
				elevation: elevationTrack,
				borderRadius: borderRadius,
				clipBehavior: Clip.antiAlias,
				color: followerColor,
				child: AnimatedBuilder(
					animation: expandAnimationController,
					builder: (context, child) {
						return SizedBox(
							width: widget.height + (expandAnimationController.value * (constraints.maxWidth - widget.height)) - followerPadding.horizontal,
							height: widget.height - followerPadding.vertical,
						);
					},
				),
			),
		);
	}

	Widget _buildThumb(BuildContext context, BoxConstraints constraints) {
		final ThemeData theme = Theme.of(context);

		final thumbColor = widget.enabled
			? widget.activeThumbColor ?? theme.colorScheme.secondary
			: widget.inactiveThumbColor ?? theme.disabledColor;

		final borderRadius = widget.borderRadius ?? BorderRadius.circular(150);

		final elevationThumb = widget.enabled ? widget.elevationThumb : 0.0;

		final TextDirection currentDirection = Directionality.of(context);
		final bool isRTL = currentDirection == TextDirection.rtl;

		return AnimatedBuilder(
			animation: swipeAnimationController,
			builder: (context, child) {
				return Transform(
					transform: Matrix4.identity()
						..translateByDouble((isRTL ? -1 : 1) * swipeAnimationController.value * (constraints.maxWidth - widget.height), 0.0, 0.0, 1.0),
					child: Container(
						padding: widget.thumbPadding,
						child: GestureDetector(
							onHorizontalDragStart: _onHorizontalDragStart,
							onHorizontalDragUpdate: (details) => _onHorizontalDragUpdate(details, constraints.maxWidth),
							onHorizontalDragEnd: _onHorizontalDragEnd,
							child: Material(
								elevation: elevationThumb,
								borderRadius: borderRadius,
								color: thumbColor,
								clipBehavior: Clip.antiAlias,
								child: SizedBox(
									width: widget.height - widget.thumbPadding.horizontal,
									height: widget.height - widget.thumbPadding.vertical,
									child: widget.thumb ?? Icon(
										Icons.arrow_forward,
										color: widget.activeTrackColor ?? widget.inactiveTrackColor,
									),
								),
							),
						),
					),
				);
			},
		);
	}

	void _onHorizontalDragStart(DragStartDetails details) {
		setState(() {
			swiped = false;
		});
		widget.onSwipeStart?.call();
	}

	void _onHorizontalDragUpdate(DragUpdateDetails details, double width) {
		final TextDirection currentDirection = Directionality.of(context);
		final bool isRTL = currentDirection == TextDirection.rtl;
		final double offset = details.primaryDelta! / (width - widget.height);

		if(!swiped && widget.enabled) {
			if(isRTL) {
				swipeAnimationController.value -= offset;
				expandAnimationController.value -= offset;
			} else {
				swipeAnimationController.value += offset;
				expandAnimationController.value += offset;
			}
			if(!toggle) {
				if(swipeAnimationController.value == 1) {
					setState(() {
						toggle = true;
						swiped = true;
						widget.onSwipe?.call(toggle);
					});
				}
			} else {
				if(swipeAnimationController.value == 0) {
					setState(() {
						toggle = false;
						swiped = true;
						widget.onSwipe?.call(toggle);
					});
				}
			}
		}
	}

	void _onHorizontalDragEnd(DragEndDetails details) {
		if(!swiped) {
			_resetAnimation();
		}
		widget.onSwipeEnd?.call();
	}

	void _resetAnimation() {
		if(!toggle) {
			setState(() {
				swipeAnimationController.animateTo(0);
				expandAnimationController.animateTo(0);
			});
		} else {
			setState(() {
				swipeAnimationController.animateTo(1);
				expandAnimationController.animateTo(1);
			});
		}
	}
}
