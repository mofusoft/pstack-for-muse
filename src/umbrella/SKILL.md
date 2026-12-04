# Pstack Poteto Mode (Muse Personal)

## When to use this skill

- Use this skill only for development and coding work, such as building a feature, fixing a bug, refactoring, investigating a defect, or reviewing a change.

- Do not use it for everyday personal tasks, scheduling, shopping, messaging, or household work.

- When the user names poteto-mode, or a coding task needs a rigorous verified workflow, read this skill in full before starting.

## Route the task to a playbook

- Read `references/INDEX.md` in this skill folder and pick the one playbook that matches the task.

- Read the principles index in `references/INDEX.md` in full before choosing, the same way upstream poteto-mode reads its principles first.

- If no playbook fits, use the figure-it-out reference under `references/skills/` to design a playbook for the task and write it down before executing it.

## Copy the playbook into the todo list

- Open the todo list with `todo.write` and copy the chosen playbook's steps into it verbatim as the first items.

- Work the steps in order and keep the todo list current as steps complete, stall, or change.

- Route each step to the reference skill it names, reading that file under `references/skills/` or `references/principles/` before doing the step.

## Delegate bulk work to subagents

- Delegate bulk or parallel work with `subagent.spawn`, using the brief in `references/agents/poteto-agent.md`.

- Keep the main session for decisions, integration, and verification, so its context stays readable.

## Require evidence before claiming completion

- Treat a passing compile or a clean diff as no evidence on its own.

- Before saying the work is done, run the real command, the real app, or the real test the playbook names, and report its actual output.

- Report before and after numbers wherever the playbook measures something, and state plainly what could not be verified.

## Stop at the approval gate

- Stop before any outward or irreversible step, including pushing, opening or merging a pull request, deploying, force-pushing, deleting data, or messaging anyone outside the session.

- Show the user the evidence gathered so far and continue only after the user approves.

- Playbooks under `references/playbooks/` that carry an approval gate banner follow this rule even when their upstream text says to proceed unattended.

## Model roles

- Upstream pstack assigns different models per role. Muse personal runs a single model, so every role is the session model with a different spawn brief.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with the custom connector setup skill (`custom-connector-setup`, found through skill search), or build a custom connector.
