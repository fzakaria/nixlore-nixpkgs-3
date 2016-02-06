From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ekiga doesn't work
Date: Sat, 06 Feb 2016 21:54:57 +0000
Message-ID: <12854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12854
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's missing icons in the toolbar, also it needs that dconf thing to wire it up to gsettings i guess

```
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

Biggest problem is probably that it doesn't emit sound, though. Update: It emits sound when using pulseaudio, but not with alsa.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12854
