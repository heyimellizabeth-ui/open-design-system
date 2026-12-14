# `@heyimellizabeth-ui/design-system`

This package is the project-owned integration layer, not a replacement for Astryx. It currently provides semantic CSS custom properties that can be used by applications and mapped onto component themes.

```css
@import "@heyimellizabeth-ui/design-system/tokens.css";
```

Use semantic roles such as `--ods-color-surface` and `--ods-color-text`; avoid coupling components to raw palette values. The default theme is intentionally neutral so product teams can apply their own brand layer.

This package is source-only and private for now. Establish component and theme mappings against Astryx, add usage examples and accessibility checks, and only then consider publishing it.
