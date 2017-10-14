From: "Stefan Siegl" <stesie@brokenpipe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] v8_6_x: 6.2.414.27 -> 6.2.414.30
Date: Sat, 14 Oct 2017 19:53:55 +0000
Message-ID: <30419.patch.285706281d34@nixpkgs.nixlore.dev>
In-Reply-To: <30419@nixpkgs.nixlore.dev>
References: <30419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30419/commits/285706281d34fcbdfa7b8f503f574afd17aeb7fb
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/v8/6_x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
index 4095ff20c2bc..26f4a168c601 100644
--- a/pkgs/development/libraries/v8/6_x.nix
+++ b/pkgs/development/libraries/v8/6_x.nix
@@ -96,7 +96,7 @@ in
 
 stdenv.mkDerivation rec {
   name = "v8-${version}";
-  version = "6.2.414.27";
+  version = "6.2.414.30";
 
   inherit doCheck;
 
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     owner = "v8";
     repo = "v8";
     rev = version;
-    sha256 = "15zrb9bcpnhljhrilqnjaak3a4xnhj8li6ra12g3gkrw3fzir9a2";
+    sha256 = "0n9bpk8njm65sm8cvlmd8qha5q22d6vp10ykq1mzim4y64wipz84";
   };
 
   postUnpack = ''
