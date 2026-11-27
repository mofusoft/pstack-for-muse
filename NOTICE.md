# Attribution and Modifications

This repository is an unofficial port of pstack for the personal Muse agent.

- Upstream: pstack, by Lauren Tan (poteto), in the official Cursor plugins
  repository, https://github.com/cursor/plugins/tree/main/pstack
- Upstream license: MIT, Copyright (c) 2026 Lauren Tan. The full license text
  is in `LICENSE` in this repository and is preserved unmodified.
- This port is not affiliated with, endorsed by, or sponsored by Cursor,
  Lauren Tan, Anthropic, or Meta.

Modifications made by this port, all produced by `scripts/generate.py` from
the rules in `transform/mapping.json`:

- Tool names and platform concepts from Cursor and Claude Code are replaced
  with the personal Muse agent's tools (for example `todo.write`,
  `subagent.spawn`, `muse.exec`, `muse.read`, `muse.create_options`).
- The upstream skills are consolidated into one umbrella custom skill,
  `pstack-poteto-mode`. Upstream skills other than poteto-mode ship as
  reference files under that skill, not as separate Muse skills, so the port
  stays inert outside development work.
- Per-role model assignment (upstream `setup-pstack`) is dropped. Muse
  personal runs a single model, so roles collapse to spawn briefs.
- Cursor-only material is dropped: the Bugbot triage reference. Playbooks
  that depend on Graphite stacked pull requests are kept as adapted
  references with their dependency stated.
- An approval gate is added. Playbooks whose upstream text proceeds through
  pushing, opening or merging a pull request, deploying, force-pushing, or
  deleting data now stop before that step and ask the user.
- Wording that named Claude Code now names Muse personal where the step
  itself still applies.
