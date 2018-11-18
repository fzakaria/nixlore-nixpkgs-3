From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs: run `all-packages-to-package-list.sh` script
Date: Sun, 18 Nov 2018 23:18:04 +0000
Message-ID: <50643.patch.197013498bcd@nixpkgs.nixlore.dev>
In-Reply-To: <50643@nixpkgs.nixlore.dev>
References: <50643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50643/commits/197013498bcd487d9cb401691a70740f12c818ac
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hint: if this conflicts with your change you can revert this commit,
rebase your change on top, run the script yourself, commit the result,
squash. It's magic.
---
 pkgs/package-list.nix           | 4222 +++++++++++++++
 pkgs/top-level/all-packages.nix | 8547 +------------------------------
 2 files changed, 4288 insertions(+), 8481 deletions(-)

[nixlore: this patch is 671794 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/package-list.nix b/pkgs/package-list.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/197013498bcd487d9cb401691a70740f12c818ac.patch
