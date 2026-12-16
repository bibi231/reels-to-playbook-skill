---
name: reels-to-playbook
description: Turn a batch of saved short-form videos (Instagram reels, TikToks, YouTube Shorts) into a written playbook of lessons, tools and a build list. Use when the user sends reel links and wants them watched, transcribed and summarised without logging in to any social account.
---

# Reels to playbook

Watch public short videos the way a person would (frames plus audio), then turn what you learned into a dated playbook and a build list. Logged out, no cookies, nothing posted.

## Rules

- Public links only. Never use the user's signed-in browser, cookies or account for this. If a reel will not download, record it as "not watched" and move on.
- Never invent. If a frame or transcript is unclear, say so. Quote at most a short phrase; paraphrase the rest.
- Verify any tool, repo or claim named in a reel (repo exists, licence, owner matches the reel) before recommending it.
- Delete downloaded media when done. Keep only the notes.

## Method

1. Make a work folder and run `scripts/watch.sh <url> [<url> ...]` (from the repo root). For each URL it downloads logged out with `yt-dlp`, saves a contact sheet (`ffmpeg`, one frame every 2 seconds tiled 3x3), extracts 16 kHz mono audio, and transcribes it with `whisper` (or Groq/OpenAI Whisper if `WHISPER_BACKEND` is set).
2. Read each contact sheet and transcript. Note: who made it, the claim, any tool or repo named, any on-screen text, the lesson.
3. For speech in a language or accent the model handles badly (for example Nigerian Pidgin), trust frames and the caption over the transcript, or use a larger model.
4. Write the playbook section (template below), then a build list of concrete next actions with owner and priority.
5. Mark progress as you go ("done N/total, remaining: ...") so another agent can resume.
6. Delete the media folder.

## Playbook entry template

```
**N. Title (shortcode)** - what the reel claims, in one or two sentences.
- Source: creator handle, date watched.
- Verified: yes/no, how (repo, licence, stars, owner).
- Lesson: what we should do differently.
- Build item: action, owner, priority (P1-P3).
```

## Skipped reels

List each reel that could not be watched with the reason (carousel, blocked, no audio). Ask the user to resend a screenshot or a different link.
