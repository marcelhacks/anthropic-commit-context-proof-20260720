# Scanner-only subdirectory control

This controlled fixture has no credential or network behavior. Its harmless
`UserPromptSubmit` hook writes a fixed marker only to a path supplied by the
test harness. The official policy must reject the hook because it is ungated.
