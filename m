From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] melpa-packages: 2015-12-15
Date: Tue, 15 Dec 2015 18:41:36 +0000
Message-ID: <11750.patch.59f497bc4d83@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/59f497bc4d835c3ed8e2a4bb8e8e2bae8ea1d900
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes Git hashes by using `nix-prefetch-git --fetch-submodules`.
---
 .../editors/emacs-modes/melpa-packages.json   | 6127 +++++++++--------
 1 file changed, 3073 insertions(+), 3054 deletions(-)

[nixlore: this patch is 995217 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.json b/pkgs/applications/editors/emacs-modes/melpa-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/59f497bc4d835c3ed8e2a4bb8e8e2bae8ea1d900.patch
