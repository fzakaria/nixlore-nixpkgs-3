From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/48] mani: 0.33.0 -> 0.35.1
Date: Mon, 07 Dec 2026 12:51:34 +0000
Message-ID: <598753.patch.be8e2b1dc504@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/be8e2b1dc5049098748292d94ea3a11fb40e8aed
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mani/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mani/package.nix b/pkgs/by-name/ma/mani/package.nix
index e862581b3a45..a96929e6983f 100644
--- a/pkgs/by-name/ma/mani/package.nix
+++ b/pkgs/by-name/ma/mani/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "mani";
-  version = "0.33.0";
+  version = "0.35.1";
 
   src = fetchFromGitHub {
     owner = "alajmo";
     repo = "mani";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-VZvkgqqPfSxTDDFm/JmWMFBXXitHRRZ4h9833MdLxGY=";
+    sha256 = "sha256-CnnhaielLlDU0yg7WH4/9nu+aM2/W3rqVi9J17pNCBk=";
   };
 
-  vendorHash = "sha256-pOqnNT6ON08WvJcBb0AL6vVCPjUKII2fEi/cSILmdKg=";
+  vendorHash = "sha256-Cq24FnP59COpBZQZwsSNZvLJZv7u68Cmaj/hhpKiYp4=";
 
   nativeBuildInputs = [
     installShellFiles
