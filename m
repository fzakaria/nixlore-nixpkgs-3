From: "Adam Oliver Zsigmond" <azsigmond@hiya.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 6.1.4 -> 6.2.5
Date: Thu, 23 Aug 2018 10:27:05 +0000
Message-ID: <45498.patch.29b92e9cb0bb@nixpkgs.nixlore.dev>
In-Reply-To: <45498@nixpkgs.nixlore.dev>
References: <45498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45498/commits/29b92e9cb0bbc3f946c78fcc23067daaaa747e9f
X-GitHub-Login: zsedem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/postman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
index 277c53b26e62..0c8daaee6ef1 100644
--- a/pkgs/development/web/postman/default.nix
+++ b/pkgs/development/web/postman/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "postman-${version}";
-  version = "6.1.4";
+  version = "6.2.5";
 
   src = fetchurl {
     url = "https://dl.pstmn.io/download/version/${version}/linux64";
-    sha256 = "2f93a860f87d842c0e0433b55cd7c46e04d1d20c0adcae8680332585dffd86eb";
+    sha256 = "9fd52b4c4ac744d3c70f28e39dbfeda3d03a8640c562e82e3744c2f9d0f8ade1";
     name = "${name}.tar.gz";
   };
 
