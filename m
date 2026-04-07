From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-ssh: 1.4.2 -> 1.4.6
Date: Tue, 07 Apr 2026 00:35:02 +0000
Message-ID: <507437.patch.7fa5512f8072@nixpkgs.nixlore.dev>
In-Reply-To: <507437@nixpkgs.nixlore.dev>
References: <507437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507437/commits/7fa5512f8072312b8fcf6a84b75a65292dec6a8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-ssh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-ssh/package.nix b/pkgs/by-name/ne/networkmanager-ssh/package.nix
index b889c89d714e..cd53e84423ea 100644
--- a/pkgs/by-name/ne/networkmanager-ssh/package.nix
+++ b/pkgs/by-name/ne/networkmanager-ssh/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "NetworkManager-ssh";
-  version = "1.4.2";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "danfruehauf";
     repo = "NetworkManager-ssh";
     tag = finalAttrs.version;
-    hash = "sha256-ExCU22V4fYuFXW/HqJ39+PbYykXu4rpk8+3/hg9KTMo=";
+    hash = "sha256-AG8nmizORl6LpwnG5b477FytAJB598LA3uWjiu/G9a8=";
   };
 
   postPatch = ''
