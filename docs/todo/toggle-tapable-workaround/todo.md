# Review the ToggleTapable Workaround

`ToggleTapable` works around FB13208258, where tapping the label of a `Toggle` does not activate it.

- Check whether the workaround is still needed on current OS versions. Remove the type if not.
- Otherwise check whether `onChange(of:initial:)` can replace assigning `isOn` in `init`. Keep the assignment if the toggle shows a wrong value for the first frame without it.
- State the affected OS versions in the workaround comments.
