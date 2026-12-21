From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtoxcore: 0.2.24 -> 0.2.25
Date: Mon, 21 Dec 2026 14:47:59 +0000
Message-ID: <605570.patch.2b4d15bb7dd2@nixpkgs.nixlore.dev>
In-Reply-To: <605570@nixpkgs.nixlore.dev>
References: <605570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605570/commits/2b4d15bb7dd271453f0bcfbaa17ddcc62d720455
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1583cf1a23610a0b69b35ab72c81b70ea7a57518)
---
 pkgs/by-name/li/libtoxcore/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtoxcore/package.nix b/pkgs/by-name/li/libtoxcore/package.nix
index bc7d68621357..d57ca49b288f 100644
--- a/pkgs/by-name/li/libtoxcore/package.nix
+++ b/pkgs/by-name/li/libtoxcore/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtoxcore";
-  version = "0.2.24";
+  version = "0.2.25";
 
   src = fetchFromGitHub {
     owner = "TokTok";
     repo = "c-toxcore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ac0nwa8sjqq7XNs0fWVhDGe4Owaw6YX15SgSgSULOgE=";
+    hash = "sha256-Tqv1m6BUDx2vMEwGL8JES7XwIlu09fBZnbKhXUIwThA=";
     fetchSubmodules = true;
   };
 
