From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] selectdefaultapplication: fix version
Date: Fri, 25 Dec 2026 23:46:10 +0000
Message-ID: <607448.patch.79feed409e61@nixpkgs.nixlore.dev>
In-Reply-To: <607448@nixpkgs.nixlore.dev>
References: <607448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607448/commits/79feed409e61d4ee96370b82dd4b6ae456fbf21e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/selectdefaultapplication/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/selectdefaultapplication/package.nix b/pkgs/by-name/se/selectdefaultapplication/package.nix
index 1e813fde9264..108a4f5f21e4 100644
--- a/pkgs/by-name/se/selectdefaultapplication/package.nix
+++ b/pkgs/by-name/se/selectdefaultapplication/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "selectdefaultapplication";
-  version = "unstable-2021-08-12";
+  version = "0-unstable-2021-08-12";
 
   src = fetchFromGitHub {
     owner = "sandsmark";
