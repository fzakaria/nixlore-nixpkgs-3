From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesurvey: 6.17.19+260832 -> 7.15.1+261217
Date: Tue, 10 Nov 2026 08:19:15 +0000
Message-ID: <585992.patch.11e70222554e@nixpkgs.nixlore.dev>
In-Reply-To: <585992@nixpkgs.nixlore.dev>
References: <585992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585992/commits/11e70222554e16984e6cd71f42412c7fea1e50e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limesurvey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limesurvey/package.nix b/pkgs/by-name/li/limesurvey/package.nix
index b6d44da33c13..7ea8dbce82b6 100644
--- a/pkgs/by-name/li/limesurvey/package.nix
+++ b/pkgs/by-name/li/limesurvey/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "limesurvey";
-  version = "6.17.19+260832";
+  version = "7.15.1+261217";
 
   src = fetchFromGitHub {
     owner = "LimeSurvey";
     repo = "LimeSurvey";
     tag = version;
-    hash = "sha256-N+JODjMfWa7Z4mjvL8zAoXWwDAbqtNpHTWUV1o0hl2I=";
+    hash = "sha256-MtltgGWKCTXHrVYm5QErMHKRadP9HVyP5DA2YuoEyE4=";
   };
 
   phpConfig = writeText "config.php" ''
