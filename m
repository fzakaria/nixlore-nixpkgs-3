From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mani: 0.35.1 -> 0.36.0
Date: Mon, 28 Dec 2026 18:32:59 +0000
Message-ID: <608603.patch.749de24f6acc@nixpkgs.nixlore.dev>
In-Reply-To: <608603@nixpkgs.nixlore.dev>
References: <608603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608603/commits/749de24f6acc10b2fad216b8bf184de587e84cb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mani/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mani/package.nix b/pkgs/by-name/ma/mani/package.nix
index a96929e6983f..8ea5b657b4d5 100644
--- a/pkgs/by-name/ma/mani/package.nix
+++ b/pkgs/by-name/ma/mani/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mani";
-  version = "0.35.1";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "alajmo";
     repo = "mani";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-CnnhaielLlDU0yg7WH4/9nu+aM2/W3rqVi9J17pNCBk=";
+    sha256 = "sha256-Zs3enH6BicArrGWpizlxhAuae3hwmk9vL8vAfDS3n/I=";
   };
 
   vendorHash = "sha256-Cq24FnP59COpBZQZwsSNZvLJZv7u68Cmaj/hhpKiYp4=";
