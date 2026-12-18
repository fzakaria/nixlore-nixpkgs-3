From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] prelink: use 0 as unstable prefix instead of date
Date: Fri, 18 Dec 2026 23:03:23 +0000
Message-ID: <604439.patch.d43b69ef3ece@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/d43b69ef3ecec6f44983e24884a0c941baf8c8fe
X-GitHub-Login: Merded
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
