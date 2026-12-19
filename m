From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/5]_gopass-hibp:_1.17.8_=E2=86=92_1.18.0?=
Date: Sat, 19 Dec 2026 10:07:39 +0000
Message-ID: <604593.patch.1d7d9824428c@nixpkgs.nixlore.dev>
In-Reply-To: <604593@nixpkgs.nixlore.dev>
References: <604593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604593/commits/1d7d9824428cc1af62a57f2f01e96799c8791021
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-hibp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-hibp/package.nix b/pkgs/by-name/go/gopass-hibp/package.nix
index 904e28d0cc2d..1ea87a880b49 100644
--- a/pkgs/by-name/go/gopass-hibp/package.nix
+++ b/pkgs/by-name/go/gopass-hibp/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-hibp";
-  version = "1.17.8";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-hibp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G0wMqrFguYJrlpdDPzDgn5StDkvfY5pGXJOEsAkGrq8=";
+    hash = "sha256-dTXDIlbbRfU1t1tiT40pFwVIZy+hZt1v2/3Eus2X6wc=";
   };
 
-  vendorHash = "sha256-CnhuvV1AbHXro2bfXztuWbg77w3bgYYmpC44clh5Rao=";
+  vendorHash = "sha256-KMMIW12jKFgEN+oDZ2sDblY+oOTsrLJsu2JhQE7m60Y=";
 
   subPackages = [ "." ];
 
