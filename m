From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go2rtc: 1.10.0 -> 1.11.0
Date: Wed, 16 Dec 2026 20:47:10 +0000
Message-ID: <603404.patch.a4ad49c63248@nixpkgs.nixlore.dev>
In-Reply-To: <603404@nixpkgs.nixlore.dev>
References: <603404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603404/commits/a4ad49c632480fe0e2da27bca79e6b3b465f1110
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go2rtc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go2rtc/package.nix b/pkgs/by-name/go/go2rtc/package.nix
index c6ffd6458811..aef1c18aadb3 100644
--- a/pkgs/by-name/go/go2rtc/package.nix
+++ b/pkgs/by-name/go/go2rtc/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go2rtc";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "AlexxIT";
     repo = "go2rtc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z39GfKxBGPvcOU2Adfu+LL29eb0+z2zW5KKg1Y7edtQ=";
+    hash = "sha256-1di+P57x0+7AzkVk5lXjF/WD0Zcl0WbBY8SVf07fDWQ=";
   };
 
-  vendorHash = "sha256-wnEh1w2/G+vVtc/9upayIV5EhzTQdJ2FoZp3E4hm/5M=";
+  vendorHash = "sha256-3sNrDrAvai5PDwgKUQ0xcGuedg6vV0PEOZGXbM5Knl8=";
 
   env.CGO_ENABLED = 0;
 
