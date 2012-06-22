From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ubuntu-font-family: rec back
Date: Fri, 22 Jun 2012 22:57:43 +0000
Message-ID: <19.patch.dd3354f00297@nixpkgs.nixlore.dev>
In-Reply-To: <19@nixpkgs.nixlore.dev>
References: <19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19/commits/dd3354f0029739cc92d7d533b5e2fa642b286d5b
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ubuntu-font-family/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/ubuntu-font-family/default.nix b/pkgs/data/fonts/ubuntu-font-family/default.nix
index bab2f3337e1b..130aeef88ab4 100644
--- a/pkgs/data/fonts/ubuntu-font-family/default.nix
+++ b/pkgs/data/fonts/ubuntu-font-family/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, unzip }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "ubuntu-font-family-0.80";
   buildInputs = [unzip];
 
