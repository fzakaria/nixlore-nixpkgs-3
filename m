From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ffmpeg: Add option to enable x11grab support.
Date: Wed, 18 Jul 2012 11:40:05 +0000
Message-ID: <54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is especially useful if you want to do screencasts and other sorts of things like that. This also involves updating ffmpeg to the latest version (0.11.1), as version 0.10 doesn't have x11grab support and it would be needed to patch it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54
base-commit: b6325a72135b875de86e25b7f1e6069349d6e3aa
