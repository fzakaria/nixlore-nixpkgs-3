From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/5]_gopass-summon-provider:_1.17.8_=E2=86=92_1.18.0?=
Date: Sat, 19 Dec 2026 10:07:41 +0000
Message-ID: <604593.patch.7e4e222737ed@nixpkgs.nixlore.dev>
In-Reply-To: <604593@nixpkgs.nixlore.dev>
References: <604593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604593/commits/7e4e222737ed6973338ad2a7db98ab7a1e4e379a
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-summon-provider/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-summon-provider/package.nix b/pkgs/by-name/go/gopass-summon-provider/package.nix
index a8b730944bd7..27bc6a1d7690 100644
--- a/pkgs/by-name/go/gopass-summon-provider/package.nix
+++ b/pkgs/by-name/go/gopass-summon-provider/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-summon-provider";
-  version = "1.17.8";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-summon-provider";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rbPLOY7tc1oIH1sr/9F4mo3YJBwauO0c6jau0PuShLo=";
+    hash = "sha256-GDdBYcUhQ/vsAff8VNdC1xkmgCa+irVEkgu7zF0ZJm4=";
   };
 
-  vendorHash = "sha256-CnhuvV1AbHXro2bfXztuWbg77w3bgYYmpC44clh5Rao=";
+  vendorHash = "sha256-KMMIW12jKFgEN+oDZ2sDblY+oOTsrLJsu2JhQE7m60Y=";
 
   subPackages = [ "." ];
 
