# Installing Eva-01 on an Existing OpenClaw Agent

Already running an OpenClaw agent? This guide walks you through adding Eva-01 on top of your existing setup without losing any of your data — memories, daily logs, projects, config, all of it stays safe.

**Time:** About 10 minutes. Your agent does the heavy lifting.

---

## Before You Start

Make sure you have:
- A working OpenClaw agent (any version)
- Your Eva-01 v4.3 download package (from evaonline.xyz)
- Access to your chat channel (Telegram, Discord, etc.)

**What gets replaced:** Eva-01's framework files (operating rules, personality template, heartbeat logic, security directives). These are new files your agent doesn't have yet.

**What stays untouched:** Everything personal — your memories, daily logs, projects, custom configs, channel settings, API credentials, and anything you've built. Eva-01 adds structure on top of your existing agent. It doesn't delete anything.

---

## Step 1: Back Up Your Current Agent

Before anything else, make a full snapshot. Open a chat with your current agent and send:

> **COPY/PASTE PROMPT 1 — Full backup:**

```
Before we do anything, I need a complete backup of my current agent.

1. Detect my operating system and use the appropriate backup location:
   - Mac: ~/Desktop/agent-backup-YYYY-MM-DD.zip
   - Windows: %USERPROFILE%\Desktop\agent-backup-YYYY-MM-DD.zip
   - Linux: ~/Desktop/agent-backup-YYYY-MM-DD.zip (or ~/agent-backup-YYYY-MM-DD.zip if no Desktop)
2. Create a zip file of my entire ~/.openclaw/workspace/ folder
3. Name it: agent-backup-YYYY-MM-DD.zip (use today's actual date)
4. Save it to my Desktop using the path above
5. After creating it, tell me the file size and confirm it includes all my files
6. Suggest I copy it to cloud storage (iCloud, Google Drive, OneDrive, Dropbox) for safekeeping
7. Confirm when done
```

Wait for confirmation. Check your Desktop for the zip. Once you see it, move on.

**Why this matters:** This is your safety net. If anything goes wrong, you restore from this zip and you're back to exactly where you started.

---

## Step 2: Install the Eva-01 Files

Tell your agent where the download is and let it handle the install:

> **COPY/PASTE PROMPT 2 — Install Eva-01:**

```
I want to install Eva-01, an AI Chief of Staff blueprint, on top of my existing agent. The Eva-01 files are at: [REPLACE THIS WITH YOUR PATH, e.g., ~/Downloads/eva-01-assistant/]

Here's what I need you to do:

1. First, if git is available, create a safety checkpoint:
   git add -A && git commit -m "pre-eva-01-install checkpoint"

2. Copy these NEW files into my workspace (these don't exist yet, so nothing gets overwritten):
   - AGENTS.md, AGENTS-REFERENCE.md, SOUL.md, HEARTBEAT.md, BOOTSTRAP.md
   - RESEARCH.md, INTEGRATIONS.md, IDENTITY.md, TOOLS.md
   - CURRENT-PRIORITIES.md, GAME-OF-LIFE.md
   - openclaw.json (but see note below about merging)
   - docs/ADVANCED-CONFIG.md
   - memory/cron-weekly-review.md, memory/inbox.md, memory/private-notes.md
   - memory/security-log.md, memory/heartbeat-state.json

3. IMPORTANT — openclaw.json: Do NOT blindly replace my existing config. Instead:
   - Back up my current openclaw.json first
   - Compare the Eva-01 version against mine
   - Keep my existing auth, channel, and plugin settings
   - Merge in Eva-01's recommended settings: model.primary (anthropic/claude-sonnet-4-6) and heartbeat.every ("2h")
   - If I don't have a heartbeat config yet, add the Eva-01 one

4. If I already have any of these files (MEMORY.md, USER.md, daily logs, etc.), DO NOT overwrite them — my existing data takes priority

5. If I have an existing MEMORY.md, keep it as-is. Eva-01 will use it.

6. If I DON'T have a USER.md yet, copy the Eva-01 template so I can fill it out

7. Walk me through what you installed and what you skipped
```

**Important:** Replace the path in the first line with wherever you saved the Eva-01 download.

---

## Step 3: Fill Out Your Profile

If you didn't already have a USER.md, open it in any text editor and fill it out. The more detail you give, the better Eva-01 knows you. At minimum: your name, role, and communication preferences.

Also review **SOUL.md** — this controls Eva-01's personality. The defaults are solid, but customize anything that doesn't fit how you want your agent to talk to you.

---

## Step 4: Run Bootstrap

Eva-01 needs to do a one-time setup. Send this:

> **COPY/PASTE PROMPT 3 — Run bootstrap:**

```
I just installed Eva-01 files in my workspace. Please read BOOTSTRAP.md and follow the setup instructions. This is a first-time install.
```

Eva-01 will:
- Learn your name from USER.md
- Personalize security directives with your name
- Initialize version control (if git is available)
- Create her first daily log
- Set up the weekly memory review
- Verify all files are in place
- Introduce herself

---

## Step 5: Verify Everything

Once bootstrap finishes, confirm nothing got lost:

> **COPY/PASTE PROMPT 4 — Verify install:**

```
Eva-01 is installed. Let's verify everything:

1. Read USER.md and confirm my info is there
2. Read MEMORY.md and confirm my existing memories are intact (if I had any)
3. Read AGENTS.md and confirm my name appears in the Constitutional Directives (all 3 locations)
4. Confirm memory/private-notes.md exists
5. Confirm memory/security-log.md exists
6. Confirm memory/heartbeat-state.json exists
7. Confirm openclaw.json is valid JSON with heartbeat set to "every": "2h"
8. Check that my existing daily logs in memory/ are still there
9. Tell me what version we're running

If anything looks wrong, tell me before we go further.
```

---

## Step 6: Done

If everything checks out, Eva-01 is running on top of your existing agent. Your old memories, logs, and data are all intact. Eva-01 just added a new operating framework on top.

From here:
- Read `shipping/FIRST-PROMPTS.md` for a guided first-session walkthrough
- Edit `CURRENT-PRIORITIES.md` to tell Eva-01 what matters this week
- Just start chatting — she'll get smarter about you every conversation

---

## If Something Went Wrong

Don't panic. You made a backup in Step 1. To restore:

> **COPY/PASTE PROMPT 5 — Roll back (only if needed):**

```
Something doesn't look right. Let's roll back.

If git is available:
1. Run: git log --oneline -5
2. Find the "pre-eva-01-install checkpoint" commit
3. Restore to that state
4. Confirm when done

If git is NOT available:
1. Delete all Eva-01 files from the workspace
2. Unzip my backup (agent-backup-YYYY-MM-DD.zip from my Desktop) back into the workspace
3. Confirm when done
```

This puts everything back exactly how it was before Eva-01. Reach out at evaonline.xyz for help, or try again.

---

## FAQ

**Q: Will I lose my memories and daily logs?**
No. Eva-01 never overwrites existing memory files. Your MEMORY.md, private notes, and daily logs are untouched.

**Q: What if I already have a SOUL.md or similar personality file?**
Eva-01's SOUL.md is installed alongside your existing files. You can merge your personality preferences into it, or keep yours and rename Eva-01's for reference.

**Q: Can I go back to my old agent setup?**
Yes. Restore from your backup zip and everything is exactly as it was.

**Q: I'm using OpenAI, not Claude. Does Eva-01 work?**
Yes. Change the model in `openclaw.json` to `"primary": "openai/gpt-4o"` and Eva-01 works the same way.

**Q: What about my existing OpenClaw plugins and MCP bridges?**
They stay. Eva-01 adds an `INTEGRATIONS.md` file that documents how to configure MCP bridges, but it doesn't touch your existing plugin or MCP setup.

---

## Making Backups a Habit

Your agent learns something new every day. A backup from 3 months ago is missing 3 months of growth. We recommend backing up weekly:

> **COPY/PASTE — Anytime backup:**

```
Please create a complete backup of my entire agent workspace right now.

1. Detect my OS and use the appropriate Desktop path
2. Create a zip of the full ~/.openclaw/workspace/ folder
3. Name it: eva-backup-YYYY-MM-DD.zip (today's date)
4. Save to Desktop
5. Tell me the file size and confirm all files are included
```

One prompt, full snapshot, 30 seconds. You can also ask your agent to set up a weekly cron job that does this automatically.
