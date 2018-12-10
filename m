From: "George Whewell" <georgerw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qmltermwidget: update to latest master to fix cool-retro-term on darwin
Date: Mon, 10 Dec 2018 13:34:24 +0000
Message-ID: <51830.patch.b2cbbb32ac94@nixpkgs.nixlore.dev>
In-Reply-To: <51830@nixpkgs.nixlore.dev>
References: <51830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51830/commits/b2cbbb32ac94bc1ca44c510f1cd044325e0f92a5
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qmltermwidget/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
index 26386e0c42c4..d73211fc486a 100644
--- a/pkgs/development/libraries/qmltermwidget/default.nix
+++ b/pkgs/development/libraries/qmltermwidget/default.nix
@@ -7,8 +7,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     repo = "qmltermwidget";
     owner = "Swordfish90";
-    rev = "v${version}";
-    sha256 = "0ca500mzcqglkj0i6km0z512y3a025dbm24605xyv18l6y0l2ny3";
+    rev = "48274c75660e28d44af7c195e79accdf1bd44963";
+    sha256 = "028nb1xp84jmakif5mmzx52q3rsjwckw27jdpahyaqw7j7i5znq6";
   };
 
   buildInputs = [ qtbase qtquick1 qtmultimedia ]
