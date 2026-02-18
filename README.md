# flutter_swipe_switch

[![License: MIT](https://img.shields.io/badge/license-MIT-purple.svg)](https://opensource.org/licenses/MIT)

Avoid accidental clicks or dialogs prevent them using SwipeSwitch.

flutter_swipe_switch is a fork of [flutter_swipe_button](https://pub.dev/packages/flutter_swipe_button) changed to work like switches.

## Screenshot

|              Example 1          |              Example 2          |              Example 3          |
| :-----------------------------: | :----------------------------:  | :-----------------------------: |
| ![](screenshots/flutter_01.png) | ![](screenshots/flutter_02.png) | ![](screenshots/flutter_03.png) |

## Getting Started

### Adding package

```yaml
flutter_swipe_switch:
  git:
    url: https://github.com/CapnOdin/flutter_swipe_switch.git
```

### Importing package

```yaml
import 'package:flutter_swipe_switch/flutter_swipe_switch.dart';
```

## How to use

```dart
bool _value = false;
SwipeSwitch(
	value: _value,
	thumb: _value ?
		Transform.flip(
			flipX: true,
			child: Icon(
				Icons.double_arrow_rounded,
				color: Colors.white,
			)
		) : const Icon(
			Icons.double_arrow_rounded,
			color: Colors.white,
		),
	child: Text(
		"Swipe to ...",
		style: TextStyle(
			color: Colors.red,
		),
	),
	activeThumbColor: Colors.red,
	activeTrackColor: Colors.grey.shade300,
	onSwipe: (value) {
		ScaffoldMessenger.of(context).showSnackBar(
			SnackBar(
				content: Text("Swipped"),
				backgroundColor: Colors.green,
			),
		);
		setstate(() {
			_value = value;
		});
	},
)

```

```dart
bool _value = false;
SwipeSwitch(
	value: _value,
	trackPadding: EdgeInsets.all(6),
	elevationThumb: 2,
	child: Text(
		"Swipe to ...",
		style: TextStyle(
			color: Colors.white,
		),
	),
	onSwipe: (value) {
		ScaffoldMessenger.of(context).showSnackBar(
			SnackBar(
				content: Text("Swipped"),
				backgroundColor: Colors.green,
			),
		);
		setstate(() {
			_value = value;
		});
	},
)

```

```dart
bool _value = false;
SwipeSwitch(
	value: _value,
	thumbPadding: EdgeInsets.all(3),
	thumb: Icon(
		Icons.chevron_right,
		color: Colors.white,
	),
	elevationThumb: 2,
	elevationTrack: 2,
	child: Text(
		"Swipe to ...".toUpperCase(),
		style: TextStyle(
			color: Colors.white,
			fontSize: 18,
			fontWeight: FontWeight.bold,
		),
	),
	onSwipe: (value) {
		ScaffoldMessenger.of(context).showSnackBar(
			SnackBar(
				content: Text("Swipped"),
				backgroundColor: Colors.green,
			),
		);
		setstate(() {
			_value = value;
		});
	},
)

```

```dart
bool _value = false;
SwipeSwitch(
	value: _value,
	borderRadius: BorderRadius.circular(8),
	activeTrackColor: Colors.amber,
	height: 60,
	child: Text(
		"Swipe to ...",
		style: TextStyle(
			color: Colors.red,
		),
	),
	onSwipe: (value) {
		ScaffoldMessenger.of(context).showSnackBar(
			SnackBar(
				content: Text("Swipped"),
				backgroundColor: Colors.green,
			),
		);
		setstate(() {
			_value = value;
		});
	},
)

```

```dart
bool _value = false;
SwipeSwitch(
	value: _value,
	activeTrackColor: Colors.blue,
	activeThumbColor: Colors.yellow,
	borderRadius: BorderRadius.zero,
	height: 30,
	child: Text(
		"Swipe to ...",
		style: TextStyle(
			color: Colors.white,
		),
	),
	onSwipe: (value) {
		ScaffoldMessenger.of(context).showSnackBar(
			SnackBar(
				content: Text("Swipped"),
				backgroundColor: Colors.green,
			),
		);
		setstate(() {
			_value = value;
		});
	},
)

```

```dart
bool _value = false;
SwipeSwitch(
	value: _value,
	width: 200,
	child: Text(
		"Swipe to ...",
		style: TextStyle(
			color: Colors.white,
		),
	),
	onSwipe: (value) {
		ScaffoldMessenger.of(context).showSnackBar(
			SnackBar(
				content: Text("Swipped"),
				backgroundColor: Colors.green,
			),
		);
		setstate(() {
			_value = value;
		});
	},
)

```

## License

  MIT License
