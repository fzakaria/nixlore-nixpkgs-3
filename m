From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xbmc: Add rtmp support
Date: Sun, 01 Feb 2015 22:03:03 +0000
Message-ID: <6090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6090
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds RTMP support to XBMC.

This was surprisingly simple.  I'm not sure why it was left as a TODO.  Whatever roadblocks the initial author ran into at the time must have gone away on their own.

I've tested this locally and it works for me.  The package compiles and the resulting binary can stream RTMP.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6090
base-commit: 9b29267511dcca53c22e68fd7b085bb98537512e
