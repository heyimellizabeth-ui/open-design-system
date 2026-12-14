# Open Design System

A design-system workspace that brings together an established component system, design research, and agent workflows. The six upstream projects are kept as Git submodules under [`sources/`](sources/); this repository's own design-system work lives under [`packages/design-system/`](packages/design-system/).

## What goes where

- **Astryx** is the primary React component system and implementation reference.
- **Bootstrap** is a compatibility and responsive-layout reference, not a second default component API.
- **UI UX Pro Max** and **Taste Skill** inform design exploration and review.
- **Everything Claude Code** and **Andrej Karpathy Skills** inform agent workflow and implementation guidance.
- **`packages/design-system`** is the project-owned layer for semantic tokens and integration conventions.

See [source roles, licenses, and update guidance](docs/sources.md) before reusing or changing upstream material.

## Get started

Clone this repository with its sources:

```sh
git clone --recurse-submodules https://github.com/heyimellizabeth-ui/open-design-system.git
```

If you already cloned it:

```sh
git submodule update --init --recursive
```

The initial project-owned deliverable is a small CSS token layer:

```css
@import "@heyimellizabeth-ui/design-system/tokens.css";
```

The package is currently source-only; it does not yet publish to a package registry. For React components, use Astryx directly while this workspace defines its integration layer.

## Contributing

Keep upstream repositories as submodules. Update one source at a time by advancing its pinned commit in a pull request, and explain what changed and why it belongs in this workspace. Do not copy upstream code into project-owned directories without checking that source's license and attribution requirements.

Run the source integrity checks locally:

```sh
git submodule update --init --recursive
bash scripts/check-sources.sh
```

## Licensing

The project-owned files do not yet have a declared license. Each submodule is a separate repository and remains under its own license. In particular, the Andrej Karpathy Skills fork currently has no detected license, so treat it as reference-only and do not copy, modify, or redistribute its contents unless its author grants permission.
