From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup
Date: Sat, 15 Jun 2019 14:21:17 +0000
Message-ID: <63159.patch.e36672b0ffd4@nixpkgs.nixlore.dev>
In-Reply-To: <63159@nixpkgs.nixlore.dev>
References: <63159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63159/commits/e36672b0ffd47472ef2ba9bfe2c51845579e6de0
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/oclgrind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/oclgrind/default.nix b/pkgs/development/tools/analysis/oclgrind/default.nix
index fafa814e5aab..4d1b22a72b5c 100644
--- a/pkgs/development/tools/analysis/oclgrind/default.nix
+++ b/pkgs/development/tools/analysis/oclgrind/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "oclgrind";
-  version = "18.3";
+  version = "18.3"; # see comment in all-packages.nix
 
   src = fetchFromGitHub {
     owner = "jrprice";
