From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] forgejo: 17.0.3 -> 17.0.4
Date: Thu, 17 Dec 2026 21:17:14 +0000
Message-ID: <603932.patch.da23c4c87be1@nixpkgs.nixlore.dev>
In-Reply-To: <603932@nixpkgs.nixlore.dev>
References: <603932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603932/commits/da23c4c87be1847c36d75064d064ed8bae413a66
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v17.0.4

(cherry picked from commit cec6194fd2ff15fc1c8b21cbe0032dd9601875ea)
---
 pkgs/by-name/fo/forgejo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index c2443110c169..091a8fb18d33 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "17.0.3";
-  hash = "sha256-G5mom6auVdi5iBV0AWiPHJBUhqa3fmGMBrtkTMU7fz0=";
+  version = "17.0.4";
+  hash = "sha256-VXA++imP5V3GT8isF+8JnISPUO4DGpGLcLUePZNn1yY=";
   npmDepsHash = "sha256-DpKuQ+jVijX0BdldFjkS+8nseJ5DXR4xw+PHGBwHKLQ=";
-  vendorHash = "sha256-HRjGncX8oOLqF4+fohgfDx8NPjtW9YzBFsL0JbEfG/E=";
+  vendorHash = "sha256-ijZs27g3zv1ND1dcxhEzAZSoZWcOP0OTI7lvqhRNrwA=";
   lts = false;
   nixUpdateExtraArgs = [
     "--override-filename"
