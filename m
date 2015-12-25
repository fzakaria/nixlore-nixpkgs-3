From: "Allan Espinosa" <allan.espinosa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubygems: 2.4.1 -> 2.5.1
Date: Fri, 25 Dec 2015 20:44:29 +0000
Message-ID: <11950.patch.c7f16152e094@nixpkgs.nixlore.dev>
In-Reply-To: <11950@nixpkgs.nixlore.dev>
References: <11950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11950/commits/c7f16152e094a67ecf13e3f0eb1363a80711b736
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/rubygems.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/rubygems.nix b/pkgs/development/interpreters/ruby/rubygems.nix
index f4942b840919..eebf5f40cde9 100644
--- a/pkgs/development/interpreters/ruby/rubygems.nix
+++ b/pkgs/development/interpreters/ruby/rubygems.nix
@@ -2,10 +2,10 @@ args @ { makeWrapper, ruby, ... }: with args;
 
 rec {
   name = "rubygems-" + version;
-  version = "2.4.1";
+  version = "2.5.1";
   src = fetchurl {
     url = "http://production.cf.rubygems.org/rubygems/${name}.tgz";
-    sha256 = "0cpr6cx3h74ykpb0cp4p4xg7a8j0bhz3sk271jq69l4mm4zy4h4f";
+    sha256 = "0wsj6si96k15f5hrbryc5gikp8lcg4p92047x9rxk0vrd1vbpm02";
   };
 
   buildInputs = [ruby makeWrapper];
