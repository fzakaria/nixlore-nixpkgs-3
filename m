From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livedl: fix version
Date: Tue, 22 Dec 2026 19:10:58 +0000
Message-ID: <606068.patch.332a7888accc@nixpkgs.nixlore.dev>
In-Reply-To: <606068@nixpkgs.nixlore.dev>
References: <606068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606068/commits/332a7888acccb775e7950b88c0c791838760ff55
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livedl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/livedl/package.nix b/pkgs/by-name/li/livedl/package.nix
index b1ca0e03d0d1..a36754b954a4 100644
--- a/pkgs/by-name/li/livedl/package.nix
+++ b/pkgs/by-name/li/livedl/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "livedl";
-  version = "unstable-2021-05-16";
+  version = "0-unstable-2021-05-16";
 
   src = fetchFromGitHub {
     owner = "himananiito";
