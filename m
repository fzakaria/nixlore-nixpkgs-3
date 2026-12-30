From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn-4: 4.0.0.beta45 -> 4.0.0.beta46
Date: Wed, 30 Dec 2026 09:39:15 +0000
Message-ID: <609361.patch.4a460fc2798f@nixpkgs.nixlore.dev>
In-Reply-To: <609361@nixpkgs.nixlore.dev>
References: <609361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609361/commits/4a460fc2798f405a5423db4d23f1b36fa80cd01f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/flash-attention/compare/fa4-v4.0.0.beta45...fa4-v4.0.0.beta46

Changelog: https://github.com/Dao-AILab/flash-attention/releases/tag/fa4-v4.0.0.beta46
---
 pkgs/development/python-modules/flash-attn-4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
index 422397c64dce..291aa7684815 100644
--- a/pkgs/development/python-modules/flash-attn-4/default.nix
+++ b/pkgs/development/python-modules/flash-attn-4/default.nix
@@ -21,7 +21,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "flash-attn-4";
-  version = "4.0.0.beta45";
+  version = "4.0.0.beta46";
   pyproject = true;
 
   src = fetchFromGitHub {
