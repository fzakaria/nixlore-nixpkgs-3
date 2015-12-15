From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] melpa-stable-packages: 2015-12-16
Date: Tue, 15 Dec 2015 18:41:39 +0000
Message-ID: <11750.patch.ccc8265d4448@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/ccc8265d44482c338c5beeccb6d777f79d5aca73
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes Git hashes by using `nix-prefetch-git --fetch-submodules`.
---
 .../emacs-modes/melpa-stable-packages.json    | 3022 +++++++++--------
 1 file changed, 1521 insertions(+), 1501 deletions(-)

[nixlore: this patch is 485944 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ccc8265d44482c338c5beeccb6d777f79d5aca73.patch
