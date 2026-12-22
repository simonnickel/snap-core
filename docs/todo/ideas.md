# Ideas

- **Font size in `preferredFont`**: `UIFont.preferredFont(for:weight:design:)` scales the font twice: it passes the already scaled size of the text style to `UIFontMetrics`, which scales it again. At Accessibility XL, `.body` has 87 instead of 40 points. Scale from the size at the default Dynamic Type size instead and add a test.
- **State of the view presenting with `modalPresentation`**: The view loses its state when the modifier switches between a sheet and an inspector, since each is applied with `.if`. With `.automaticFixed` on an iPad in the compact size class, this happens each time the modal opens and closes. Apply both without changing the identity of the view.
- **State of the bottom view in `ScrollViewWithBottomView`**: The bottom view loses its state when the keyboard moves it into the scroll content or back, since both places are separate branches. Keep its identity, or document the limitation in the doc comment.
