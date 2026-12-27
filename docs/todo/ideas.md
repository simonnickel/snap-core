# Ideas

- **Font size in `preferredFont`**: `UIFont.preferredFont(for:weight:design:)` scales the font twice: it passes the already scaled size of the text style to `UIFontMetrics`, which scales it again. At Accessibility XL, `.body` has 87 instead of 40 points. Scale from the size at the default Dynamic Type size instead and add a test.
- **State of the view presenting with `modalPresentation`**: The view loses its state when the modifier switches between a sheet and an inspector, since each is applied with `.if`. With `.automaticFixed` on an iPad in the compact size class, this happens each time the modal opens and closes. For the same reason, `onDismiss` is not called there when the binding closes the sheet. Apply both without changing the identity of the view. `.automaticFixed` also does not keep its style when the size class becomes compact while the modal is open, since SwiftUI sets the binding to `false` and back. The content of an inspector appears before the modal opens, so its `onAppear` and `task` run early. This is how `inspector` works, so the doc comment should say it.
- **State of the bottom view in `ScrollViewWithBottomView`**: The bottom view loses its state when the keyboard moves it into the scroll content or back, since both places are separate branches. Keep its identity, or document the limitation in the doc comment.

## Unreviewed

- **Empty string in `uppercasedFirstLetter`**: `String.uppercasedFirstLetter` crashes on an empty string, since it reads the character at `startIndex`. Return the empty string instead and add a test.
- **Closures without `@ViewBuilder`**: The `content` of `ScrollViewWith`, the `label` of `PickerTapable` and `ToggleTapable` and the `bottomBackground` of `ScrollViewWithBottomView` accept only a single view. Add `@ViewBuilder` to the parameters.
- **Outdated workarounds**: Some workarounds had no effect on iOS 27.2 or macOS 27.2. Check them on the oldest supported OS versions, then remove them or state the affected versions.
  - `EmptyNoSpaceView`: `EmptyView` takes no space in a `DisclosureGroup` either. In a stack, `EmptyNoSpaceView` even adds a gap.
  - `PickerTapable`: It behaves like `Picker` with the styles `.menu` and `.automatic`. On macOS, it also overrides the tint of the app to avoid a crash.
  - `ScrollViewWithBottomView`: The TODO about the missing `bottomBackground` on macOS looks outdated, since the background appears in a rendered image.
- **Missing FB numbers**: `AGENTS.md` says that the FB numbers of the workarounds are in source comments, but `EmptyNoSpaceView` and `ReloadOnAppearModifier` have none. Add them or correct `AGENTS.md`. `ReloadOnAppearModifier` also does not state which problem it works around, nor that it runs the `onAppear` and `task` of its content twice.
- **`enabled` and `controlState` against `isEnabled`**: Both values can contradict `\.isEnabled`. Inside a view with `.enabled(false)`, `.enabled(true)` sets `\.enabled` to `true`, although the view stays disabled. `.disabled(true)` changes neither value. Decide whether both should follow `\.isEnabled`.
- **Wide content in `ScrollViewWith`**: `hasOverflow` stays `false` for content that is only too wide, although the doc comment and the code cover the width. Report it, or limit both to the height.
- **`EdgeInsets` helpers in two packages**: `EdgeInsets(horizontal:vertical:)` and `EdgeInsets.zero` also exist in `snap-foundation`, so they are ambiguous in a file that imports both packages. Keep them in one of the two.
- **Need for `GeometryViewSizeKey`**: It delivers `.zero` when a view such as a `List` or a `TextField` follows the measured one, since `reduce` always takes the next value. Remove it in favor of `onGeometryChange`, or ignore `.zero` in `reduce`.
- **`Sendable` for `ModalPresentationStyle` and `ViewControlState`**: Both enums lack the conformance, so a static constant of such a type does not compile outside of a global actor. Add it.
