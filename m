From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] !fixup
Date: Tue, 12 Mar 2019 22:50:54 +0000
Message-ID: <57549.patch.516e8a481e2c@nixpkgs.nixlore.dev>
In-Reply-To: <57549@nixpkgs.nixlore.dev>
References: <57549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57549/commits/516e8a481e2cc59fd79a55d687064d0583261114
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/janet/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index 5e469d1b25f2..00acfd0df8c1 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -1,8 +1,7 @@
 { stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "janet-${version}";
-
+  pname = "janet";
   version = "0.4.0";
 
   src = fetchFromGitHub {
