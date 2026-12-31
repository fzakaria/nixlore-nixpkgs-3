From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartcrop: fix version
Date: Thu, 31 Dec 2026 20:46:05 +0000
Message-ID: <609949.patch.9a0cb6ac6995@nixpkgs.nixlore.dev>
In-Reply-To: <609949@nixpkgs.nixlore.dev>
References: <609949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609949/commits/9a0cb6ac6995971e1dc7b3940effbe599306279e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartcrop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartcrop/package.nix b/pkgs/by-name/sm/smartcrop/package.nix
index 2acf8353c04a..bb43cdac25c5 100644
--- a/pkgs/by-name/sm/smartcrop/package.nix
+++ b/pkgs/by-name/sm/smartcrop/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule {
   pname = "smartcrop";
-  version = "unstable-2023-03-16";
+  version = "0.3.0-unstable-2023-03-16";
 
   src = fetchFromGitHub {
     owner = "muesli";
