# Changelog

## [0.1.6] - 2026-12-15

- The plugin file `main.js` is minified and smaller (3.5 kB instead of 5.8 kB); the plugin works exactly as before.

## 0.1.5 - 2026-11-16

- Maintenance verification for Obsidian 1.15.1 on macOS desktop.
- Align folder row icons and labels at the start so host button centering does not obscure tree indentation.
- Add reproducible official Obsidian lint checks.

## 0.1.4 - 2026-10-25

- Reveal the sidebar leaf when opening the view, including an already-created view.
- Cross-platform production build.


## 0.1.3

- Removed `Obsidian` from the manifest description to satisfy directory metadata review.
- Stopped detaching custom view leaves during `onunload`, preserving user pane placement.
- Removed `workspace.revealLeaf` usage so the plugin stays compatible with the declared `minAppVersion`.
- Hardened `npm run community:check` to catch these automatic-review failures before release.

## 0.1.2

- Clarified the plugin scope as a read-only alternate navigation pane, not a File Explorer replacement.
- Updated public metadata copy to emphasize no native File Explorer patching or replacement.

## 0.1.1

- Render children lazily from public `TFolder.children` instead of rebuilding a full vault tree every render.
- Reduced bundle size by keeping recursive tree construction out of runtime view rendering.
- Added one-level sort coverage for the lazy runtime path.

## 0.1.0

- Initial public-API-only Folder Sort View.
- Added custom sidebar view, Z-to-A folder ordering, A-to-Z file ordering, tests, smoke tooling, and community review scaffold.
