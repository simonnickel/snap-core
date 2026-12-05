# Limit Adjusted Color Values

`Color.adjusted` passes values outside of `0...1` on to `Color`, such as `1.15` after adding `0.25` to a hue of `0.9`.

- Check what `Color` does with such values.
- Wrap the hue around and limit the other values to the range, unless the check shows a reason not to.
- Add tests for values that leave the range.
