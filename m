From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cpp-gsl: unstable-2017-02-15 -> unstable-03-06
Date: Fri, 09 Mar 2018 11:45:53 +0000
Message-ID: <36630.patch.17d4720eeea6@nixpkgs.nixlore.dev>
In-Reply-To: <36630@nixpkgs.nixlore.dev>
References: <36630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36630/commits/17d4720eeea604808fe927c147ba847e8647b231
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/cpp-gsl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cpp-gsl/default.nix b/pkgs/development/libraries/cpp-gsl/default.nix
index 833275c72bd0..97e797d5456a 100644
--- a/pkgs/development/libraries/cpp-gsl/default.nix
+++ b/pkgs/development/libraries/cpp-gsl/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "GSL-unstable";
-  version = "2017-02-15";
+  version = "2018-03-06";
   name = "${pname}-${version}";
 
   src = fetchFromGitHub {
