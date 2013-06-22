From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/47] Last update to emacsPackages.
Date: Sat, 22 Jun 2013 00:04:58 +0000
Message-ID: <664.patch.d90eab5d9cf9@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/d90eab5d9cf9e11c00a0e681f39bfd6dc98f3147
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This set of Emacs packages corresponds to evaluation #134 of next on
http://hydra.tarn-vedra.de. It contains 914 successfully build
packages and 102 failures (mostly invalid package declarations).

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/top-level/emacs-packages-generated.nix | 2501 ++++++++++---------
 1 file changed, 1377 insertions(+), 1124 deletions(-)

[nixlore: this patch is 294398 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/emacs-packages-generated.nix b/pkgs/top-level/emacs-packages-generated.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d90eab5d9cf9e11c00a0e681f39bfd6dc98f3147.patch
