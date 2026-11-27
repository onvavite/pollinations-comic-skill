[![Made with pollinations.ai](https://raw.githubusercontent.com/pollinations/pollinations/main/packages/ui/src/brand/badge-made-with.svg)](https://pollinations.ai/?ref=badge)

# pollinations-comic

An [Agent Skills](https://agentskills.io) skill that turns one idea into a
finished **4-panel comic strip** with Pollinations models: a script from a
text model, four panels from an image model, and a shareable comic page.

## Install

Copy `SKILL.md` into your agent's skills folder (Claude Code, Codex,
Cursor, …), or read it directly — it is self-contained. It works with the
[`polli` CLI](https://github.com/pollinations/pollinations/tree/main/packages/polli-cli)
when installed, and falls back to the REST API otherwise.

## Use

Ask your agent to make a comic:

> Make a 4-panel comic about Pip, a small round robot bee who finds a magic
> flower that paints pictures from spoken words.

The skill:

1. Writes a 4-beat script (setup → twist → turn → payoff) with a text model.
2. Draws 4 panels with an image model, repeating the same character
   description verbatim so the hero stays recognisable.
3. Assembles a single HTML comic page + a 16:9 contact sheet.
4. Checks the result panel by panel before calling it done.

Or run the scripted version:

```bash
./scripts/make-comic.sh "Pip, a small round robot bee, finds a magic flower" ./my-comic
```

## Example

[`examples/pip/`](examples/pip/) — **Pip the Pollen Bee**, made end to end
with this skill. Script: `openai/gpt-5.4-nano`. Panels:
`black-forest-labs/flux.1-schnell`. Total spend: **~$0.01**.

![Pip the Pollen Bee — 4-panel comic](examples/pip/screenshot.png)

## Cost

About **$0.01 per comic** on the default models (1 short text call + 4
images). No key is ever pasted anywhere: authenticate once with
`polli auth login` or `POLLINATIONS_API_KEY`.

## Built for

[Pollinations](https://pollinations.ai) community quest
[#20020](https://github.com/pollinations/pollinations/issues/20020) — "An
agent skill that makes something creative with Pollinations".
