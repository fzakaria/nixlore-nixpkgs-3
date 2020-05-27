From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert ".github/CODEOWNERS: add podman team"
Date: Wed, 27 May 2020 13:50:16 +0000
Message-ID: <89024.patch.61fd24350827@nixpkgs.nixlore.dev>
In-Reply-To: <89024@nixpkgs.nixlore.dev>
References: <89024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89024/commits/61fd24350827860b94a29e79b4c96a8c08adf407
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 89b6d5f175e276acdacfdaee2b0bb2e141076ab9.
---
 .github/CODEOWNERS | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 5376d51a6178..c18afe37b306 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -187,9 +187,3 @@
 /pkgs/build-support/build-pecl.nix       @NixOS/php
 /pkgs/development/interpreters/php       @NixOS/php
 /pkgs/top-level/php-packages.nix         @NixOS/php
-
-# Podman, CRI-O modules and related
-/nixos/modules/virtualisation/containers.nix @NixOS/podman
-/nixos/modules/virtualisation/cri-o.nix      @NixOS/podman
-/nixos/modules/virtualisation/podman.nix     @NixOS/podman
-/nixos/tests/podman.nix                      @NixOS/podman
