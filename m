From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flink: 2.3.1 -> 2.4.0
Date: Mon, 21 Dec 2026 13:25:28 +0000
Message-ID: <605534.patch.9f27b8b63a76@nixpkgs.nixlore.dev>
In-Reply-To: <605534@nixpkgs.nixlore.dev>
References: <605534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605534/commits/9f27b8b63a7622e14d08ece4d7c5bff87941be13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flink/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flink/package.nix b/pkgs/by-name/fl/flink/package.nix
index dc260b35049b..2649c159ef36 100644
--- a/pkgs/by-name/fl/flink/package.nix
+++ b/pkgs/by-name/fl/flink/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "flink";
-  version = "2.3.1";
+  version = "2.4.0";
 
   src = fetchurl {
     url = "mirror://apache/flink/${pname}-${version}/${pname}-${version}-bin-scala_2.12.tgz";
-    sha256 = "sha256-L9ojWAdM6Ian0fhpr/cPKucuIJjUl9/IROrYbL1kQCs=";
+    sha256 = "sha256-9IhSAhbJ9QAD3fmPG0YfZceC2/YH842mZOp94v50cMQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
