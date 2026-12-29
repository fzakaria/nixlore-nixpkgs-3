From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libunwind: 1.8.3 -> 1.10.0
Date: Tue, 29 Dec 2026 15:31:48 +0000
Message-ID: <608976.patch.8509941fdea4@nixpkgs.nixlore.dev>
In-Reply-To: <608976@nixpkgs.nixlore.dev>
References: <608976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608976/commits/8509941fdea40bc1a86175dbcc94d05e84ffcc18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libunwind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
index b14a0040c43e..7d01d239a696 100644
--- a/pkgs/development/libraries/libunwind/default.nix
+++ b/pkgs/development/libraries/libunwind/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunwind";
-  version = "1.8.3";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "libunwind";
     repo = "libunwind";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ed+FUPApDxNHxznXMhiTeNr8yRxRDSCyJJdIhouGNho=";
+    hash = "sha256-b9S6agHTIqb+6VnoQJPJTfJbSN0DJLInjPKwPLYp3oo=";
   };
 
   postPatch =
