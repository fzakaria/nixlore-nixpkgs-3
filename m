From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] utf8proc: 1.2 -> 1.3
Date: Thu, 03 Sep 2015 23:07:29 +0000
Message-ID: <9649.patch.3fc1afb0ecd6@nixpkgs.nixlore.dev>
In-Reply-To: <9649@nixpkgs.nixlore.dev>
References: <9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9649/commits/3fc1afb0ecd623973511baaa8000b2a65a558a30
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/utf8proc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/utf8proc/default.nix b/pkgs/development/libraries/utf8proc/default.nix
index c8a2fd6a4e99..45cfc221c638 100644
--- a/pkgs/development/libraries/utf8proc/default.nix
+++ b/pkgs/development/libraries/utf8proc/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "utf8proc-${version}";
-  version = "v1.2";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "JuliaLang";
     repo = "utf8proc";
-    rev = "${version}";
-    sha256 = "1ryjlcnpfm7fpkq6444ybi576hbnh2l0w7kjhbqady5lxwjyg3pf";
+    rev = "v${version}";
+    sha256 = "0z24pfdym2m0f92qyf2wc8rai91q5bv021jxhxankdhb3f8hmqf9";
   };
 
   makeFlags = [ "prefix=$(out)" ];
