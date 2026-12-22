From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_pdfpc:_4.7.0_=E2=86=92_4.8.0?=
Date: Tue, 22 Dec 2026 20:46:54 +0000
Message-ID: <606129.patch.9b965117e861@nixpkgs.nixlore.dev>
In-Reply-To: <606129@nixpkgs.nixlore.dev>
References: <606129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606129/commits/9b965117e861849bc4818cb38439412470f7ec8d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdfpc/package.nix b/pkgs/by-name/pd/pdfpc/package.nix
index 2ed860b14977..a34bf2bba860 100644
--- a/pkgs/by-name/pd/pdfpc/package.nix
+++ b/pkgs/by-name/pd/pdfpc/package.nix
@@ -32,13 +32,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdfpc";
-  version = "4.7.0";
+  version = "4.8.0";
 
   src = fetchFromGitHub {
     repo = "pdfpc";
     owner = "pdfpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fPhCrn1ELC03/II+e021BUNJr1OKCBIcFCM7z+2Oo+s=";
+    hash = "sha256-j++QbBDzS/wkRCrw7vgbfzGHbD+TTL2cnW5mWlnyr4s=";
   };
 
   nativeBuildInputs = [
