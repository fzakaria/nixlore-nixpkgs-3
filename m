From: =?utf-8?q?Nicol=C3=B2_Balzarotti?= <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] non: 2016-04-05 -> 2016-12-07
Date: Fri, 09 Dec 2016 09:41:59 +0000
Message-ID: <21015.patch.f3fda199fd9e@nixpkgs.nixlore.dev>
In-Reply-To: <21015@nixpkgs.nixlore.dev>
References: <21015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21015/commits/f3fda199fd9e316690b5ffe95caad90dad447f72
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/non/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/non/default.nix b/pkgs/applications/audio/non/default.nix
index 9217bc285bce..a7252b9e28a3 100644
--- a/pkgs/applications/audio/non/default.nix
+++ b/pkgs/applications/audio/non/default.nix
@@ -4,12 +4,12 @@
 
 stdenv.mkDerivation rec {
   name = "non-${version}";
-  version = "2016-04-05";
+  version = "2016-12-07";
   src = fetchFromGitHub {
     owner = "original-male";
     repo = "non";
-    rev = "16885e69fe865495dc32d869d1454ab148b0dca6";
-    sha256 = "1nwzzgcdpbqh5kjvz40yy5nmzvpp8gcr9biyhhwi68s5bsg972ss";
+    rev = "754d113b0e3144a145d50bde8370ff2cae98169c";
+    sha256 = "04h67vy966vys6krgjsxd7dph4z46r8c6maw1hascxlasy3bhhk0";
   };
 
   buildInputs = [ pkgconfig python2 cairo libjpeg ntk libjack2 libsndfile
