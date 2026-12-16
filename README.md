# reels-to-playbook-skill

A Claude Code / agent skill that turns a batch of saved short videos (Instagram reels, TikToks, YouTube Shorts) into a written playbook and a build list. It watches them the way a person would, using frames and audio, and never needs a social login.

How it works: `yt-dlp` (logged out, no cookies) downloads each public link, `ffmpeg` makes a contact sheet (a frame every 2 seconds, tiled 3x3) and a 16 kHz audio track, and Whisper transcribes the audio. The agent reads the sheets and transcripts, verifies any tool or repo named, and writes dated lessons plus prioritised actions. Media is deleted afterwards.

## Install

```bash
# as a Claude Code skill
mkdir -p ~/.claude/skills && cp -r skill/reels-to-playbook ~/.claude/skills/
# helper script dependencies
pip install yt-dlp openai-whisper   # and install ffmpeg
```

## Example

```bash
OUT=./reels-work ./scripts/watch.sh https://www.instagram.com/reel/EXAMPLE/
```

Then ask your agent: "Use the reels-to-playbook skill on ./reels-work and write the playbook section."

## Design rules baked into the skill

- Public links only; never your signed-in browser or cookies.
- Never invent what a frame or transcript does not show; list unwatched reels honestly.
- Verify named repos and tools (exists, licence, owner) before recommending them.
- Progress markers so another agent can resume a half-finished batch.

## Contributing

Issues and pull requests are welcome, especially for other platforms and transcription backends.

Built by [TrueWeb Solutions, Abuja](https://trueweb.com.ng). Licence: MIT.
