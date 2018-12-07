From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bundix: 2.4.0 -> 2.4.1
Date: Fri, 07 Dec 2018 13:18:49 +0000
Message-ID: <51660.patch.08e2ce206635@nixpkgs.nixlore.dev>
In-Reply-To: <51660@nixpkgs.nixlore.dev>
References: <51660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51660/commits/08e2ce2066354824cc93b3eb861bcd2e8d914c4f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #51656
---
 pkgs/development/ruby-modules/bundix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundix/default.nix b/pkgs/development/ruby-modules/bundix/default.nix
index d0782513c759..45be83f6ebee 100644
--- a/pkgs/development/ruby-modules/bundix/default.nix
+++ b/pkgs/development/ruby-modules/bundix/default.nix
@@ -6,13 +6,13 @@ buildRubyGem rec {
 
   name = "${gemName}-${version}";
   gemName = "bundix";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "manveru";
     repo = "bundix";
     rev = version;
-    sha256 = "1lq8nday6031mj7ivnk2wd47v2smz6frnb8xh2yhyhpld045v1rz";
+    sha256 = "175qmv7dj7v50v71b78dzn5pb4a35ml6p15asks9q1rrlkz0n4gn";
   };
 
   buildInputs = [ ruby bundler ];
