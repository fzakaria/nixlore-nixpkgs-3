From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrcpy: 5.0.1 -> 5.2
Date: Sat, 12 Dec 2026 02:28:58 +0000
Message-ID: <601135.patch.28c9e41d4b79@nixpkgs.nixlore.dev>
In-Reply-To: <601135@nixpkgs.nixlore.dev>
References: <601135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601135/commits/28c9e41d4b79655ef919a5e759c9191379e72c2c
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Genymobile/scrcpy/releases/tag/v5.2
https://github.com/Genymobile/scrcpy/releases/tag/v5.1

Diff: https://github.com/Genymobile/scrcpy/compare/v5.0.1...v5.2

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/sc/scrcpy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scrcpy/package.nix b/pkgs/by-name/sc/scrcpy/package.nix
index e98550198fed..29575f71812d 100644
--- a/pkgs/by-name/sc/scrcpy/package.nix
+++ b/pkgs/by-name/sc/scrcpy/package.nix
@@ -17,12 +17,12 @@
 }:
 
 let
-  version = "5.0.1";
+  version = "5.2";
   prebuilt_server = fetchurl {
     name = "scrcpy-server";
     inherit version;
     url = "https://github.com/Genymobile/scrcpy/releases/download/v${version}/scrcpy-server-v${version}";
-    hash = "sha256-dk6295gR1SEf6d80ESCIK6mZTHphuJfXvz+2YuU7xTY=";
+    hash = "sha256-JMB3y2dbcq36dZ6dRqVhWFIBqZn7oXLhlt6FxxquflY=";
   };
 in
 stdenv.mkDerivation {
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     owner = "Genymobile";
     repo = "scrcpy";
     tag = "v${version}";
-    hash = "sha256-zms3jDqo8CgIyaAglw13dAF0OP7mCP18Z2nIWyq0Thg=";
+    hash = "sha256-pXD3ZsEIGZboGK8YOh2qa3yBQVZ/DLbLpfzjjQNPxEY=";
   };
 
   nativeBuildInputs = [
