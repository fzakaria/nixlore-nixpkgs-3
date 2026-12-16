From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mani: 0.33.0 -> 0.35.1
Date: Wed, 16 Dec 2026 16:55:52 +0000
Message-ID: <603269.patch.7ac8539f6b5b@nixpkgs.nixlore.dev>
In-Reply-To: <603269@nixpkgs.nixlore.dev>
References: <603269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603269/commits/7ac8539f6b5b1157bc1782d1f163805d3b92ea93
X-GitHub-Login: r-ryantm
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
