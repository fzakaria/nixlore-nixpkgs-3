From: "ekzyis" <ramdip.singhgill@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aflplusplus: 5.00c -> 5.03c
Date: Sat, 26 Dec 2026 02:43:34 +0000
Message-ID: <607477.patch.d9266a2f204f@nixpkgs.nixlore.dev>
In-Reply-To: <607477@nixpkgs.nixlore.dev>
References: <607477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607477/commits/d9266a2f204f70a35c5c333de2411a884b3eda2b
X-GitHub-Login: ekzyis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/aflplusplus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index 26c394b75fed..5b86dc7af269 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -53,7 +53,7 @@ let
 
   aflplusplus = stdenvNoCC.mkDerivation rec {
     pname = "aflplusplus";
-    version = "5.00c";
+    version = "5.03c";
 
     src = fetchFromGitHub {
       owner = "AFLplusplus";
@@ -61,9 +61,9 @@ let
       tag = "v${version}";
       hash =
         if withNyx then
-          "sha256-a11ff9cxaQd7I06xHDahrysuce92M5zSGsamTaFNLYU="
+          "sha256-bA9sIUXbgK3qhg56ttiFkSQCPjs5q+5ejPxVWyqJpnE="
         else
-          "sha256-lox5UYCSjp4Vu6oBc5+wZDBAufGaCiVxJqp74LDrw8k=";
+          "sha256-kQ4f/4F3nlPp0wxG7HE3QSJvQYbfRy0BfYJMVGg1o4w=";
       fetchSubmodules = withNyx;
     };
 
