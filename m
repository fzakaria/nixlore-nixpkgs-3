From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] update to 2013Q1 Intel Graphics Stack Release
Date: Thu, 23 May 2013 23:29:50 +0000
Message-ID: <556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changeset updates to all of the versions in
https://01.org/linuxgraphics/downloads/2013/2013q1-intel-graphics-stack-release
(but does not regression from newer version).

I tried generating 'servers/x11/xorg/default.nix' with the perl script,
but unrelated packges changed, so I just manually updated the file.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556
base-commit: d9acff2128faf27bf2b75c70c293b97a8b4db0b5
