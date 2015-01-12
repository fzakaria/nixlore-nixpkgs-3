From: "Deewiant" <Deewiant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wicd: fix wicd-curses with new urwid
Date: Mon, 12 Jan 2015 19:53:13 +0000
Message-ID: <5734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5734
X-GitHub-Login: Deewiant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See e.g. https://bugzilla.redhat.com/show_bug.cgi?id=894646 — without
this patch, wicd-curses throws an AttributeError on startup. The patch
is a cut-down version of the one added there by Pavel Zhukov.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5734
base-commit: 757071af5bd1bf2563748be38f6248d0effa5fcc
