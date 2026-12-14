# Source repositories

The submodules are pinned to specific commits in the parent repository. Their configured `main` branch is a hint for maintainers when checking for upstream changes; normal clones use the pinned commits.

| Source | Role in this workspace | License status | Update policy |
| --- | --- | --- | --- |
| [Astryx](../sources/astryx) | Primary React component system and API reference. Prefer consuming Astryx rather than duplicating its components. | MIT | Review upstream changes and update the pin in a dedicated pull request. |
| [Bootstrap](../sources/bootstrap) | Responsive CSS/layout and compatibility reference. | MIT | Reference as needed; do not make Bootstrap a parallel default API. |
| [Everything Claude Code](../sources/everything-claude-code) | Agent engineering workflow and repository-convention reference. | MIT | Adopt workflow guidance selectively and document changes here. |
| [Andrej Karpathy Skills](../sources/andrej-karpathy-skills) | Reference for concise, goal-driven agent behavior. | **No license file was found and GitHub detected no license. Reference-only; no copying or redistribution.** | Keep the submodule pointer for discovery only. Ask the author for permission before reusing its contents. |
| [UI UX Pro Max](../sources/ui-ux-pro-max-skill) | Design research and UI/UX ideation reference. | MIT | Use as an input to design decisions, not as a substitute for accessibility and product review. |
| [Taste Skill](../sources/taste-skill) | Visual quality and critique reference. | MIT | Use for critique; validate outcomes against project needs and accessibility. |

## Updating a source

1. Read the upstream changelog and inspect the proposed commit range.
2. Check for license, attribution, and compatibility changes.
3. Advance only the relevant submodule pointer.
4. Describe the practical impact in the pull request.
5. Run `bash scripts/check-sources.sh` and review any changed license status.

Submodules remain separate repositories: their commits, issue trackers, and licenses are not governed by any license chosen for this repository.
