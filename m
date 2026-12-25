From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] python3Packages: fix tokenizers alias spacing
Date: Fri, 25 Dec 2026 17:39:20 +0000
Message-ID: <607317.patch.ea17f0ccd430@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/ea17f0ccd4302e1829ef702624aa2fd25fb6fb3f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4a6af1c7dff5..4e5d0c89ef49 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21404,6 +21404,7 @@ self: super: with self; {
   tokenize-rt = callPackage ../development/python-modules/tokenize-rt { };
 
   tokenizers = callPackage ../development/python-modules/tokenizers { };
+
   tokenizers_0 = callPackage ../development/python-modules/tokenizers/0.nix { };
 
   tokenlib = callPackage ../development/python-modules/tokenlib { };
