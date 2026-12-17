From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adscan: 15.0.0 -> 15.1.0
Date: Thu, 17 Dec 2026 22:00:59 +0000
Message-ID: <603961.patch.5ac6c58fefdf@nixpkgs.nixlore.dev>
In-Reply-To: <603961@nixpkgs.nixlore.dev>
References: <603961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603961/commits/5ac6c58fefdf447c685bf3cef812682281afb81a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adscan/package.nix b/pkgs/by-name/ad/adscan/package.nix
index 402212ee9dfa..81c11133c884 100644
--- a/pkgs/by-name/ad/adscan/package.nix
+++ b/pkgs/by-name/ad/adscan/package.nix
@@ -15,14 +15,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "adscan";
-  version = "15.0.0";
+  version = "15.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ADScanPro";
     repo = "adscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NjPFD/JLkL2O4iXzHxC+jr0YtFPsh611c3phYhuf3N4=";
+    hash = "sha256-J2zvVhHIYV90ccr+ZRX7fbCek45RacgviJWZznGr0+4=";
   };
 
   pythonRelaxDeps = [ "credsweeper" ];
