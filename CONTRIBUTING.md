# Contributing

For anything larger than a small fix, open an issue first so we can agree on the approach.

## Build

You need Xcode 26. CI uses Xcode 26.6.

```sh
make run        # build and open a debug copy
make test-unit  # run the CueKit tests
make test-ui    # run the UI tests, which take over your keyboard and mouse
```

Debug builds use their own data folder, so they do not touch the library of an installed Cue.

macOS can forget the Accessibility permission after each unsigned build. To avoid that, copy `.env.example` to `.env` and set `DEVELOPMENT_TEAM` to your Apple team ID.

## Layout

| Path | Contents |
| --- | --- |
| `App` | The macOS app: windows, views, and system integration |
| `CueKit` | Logic and storage, with unit tests |
| `UITests` | Keyboard-driven UI tests |
| `schemas` | The format of exported actions |
| `scripts` | Release tooling |

`Cue.xcodeproj` is generated from `project.yml`. If you add, move, or remove a file in `App` or `UITests`, run `make project` and commit the result. Use XcodeGen 2.46.0. Other versions write a different project file, which fails CI.

## Pull requests

- Keep each pull request to one change.
- Add a test for logic you change in CueKit.
- Include before and after screenshots for UI changes. Use sample data, because this repository is public.

Merging a code change to `main` publishes a release.
