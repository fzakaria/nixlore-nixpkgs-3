From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] prelink: use 0 as unstable prefix instead of date
Date: Sun, 27 Dec 2026 00:34:17 +0000
Message-ID: <607829.patch.3093a82fed86@nixpkgs.nixlore.dev>
In-Reply-To: <607829@nixpkgs.nixlore.dev>
References: <607829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607829/commits/3093a82fed861ebc30270089392ed1ab167dd98a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prelink/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prelink/package.nix b/pkgs/by-name/pr/prelink/package.nix
index 2c999355feea..69f96321507e 100644
--- a/pkgs/by-name/pr/prelink/package.nix
+++ b/pkgs/by-name/pr/prelink/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "prelink";
-  version = "20151030-unstable-2024-07-02";
+  version = "0-unstable-2024-07-02";
 
   src = fetchgit {
     url = "https://git.yoctoproject.org/prelink-cross";
