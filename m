From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libbacktrace: 2018-06-05 -> 2020-05-13
Date: Mon, 28 Oct 2019 12:08:24 +0000
Message-ID: <72161.patch.4d3baf68ba6c@nixpkgs.nixlore.dev>
In-Reply-To: <72161@nixpkgs.nixlore.dev>
References: <72161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72161/commits/4d3baf68ba6ccb098998644c7f6ed36eb3ac9a60
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libbacktrace/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
index 7dc090a0f704..0032941f870e 100644
--- a/pkgs/development/libraries/libbacktrace/default.nix
+++ b/pkgs/development/libraries/libbacktrace/default.nix
@@ -3,12 +3,12 @@ let
   yesno = b: if b then "yes" else "no";
 in stdenv.mkDerivation rec {
   pname = "libbacktrace";
-  version = "2018-06-05";
+  version = "2020-05-13";
   src = fetchFromGitHub {
     owner = "ianlancetaylor";
     repo = pname;
-    rev = "5a99ff7fed66b8ea8f09c9805c138524a7035ece";
-    sha256 = "0mb81x76k335iz3h5nqxsj4z3cz2a13i33bkhpk6iffrjz9i4dhz";
+    rev = "9b7f216e867916594d81e8b6118f092ac3fcf704";
+    sha256 = "0qr624v954gnfkmpdlfk66sxz3acyfmv805rybsaggw5gz5sd1nh";
   };
   configureFlags = [
     "--enable-static=${yesno enableStatic}"
