From: "Fatih Altinok" <fatih@picussecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bump flow version from 0.32.0 to 0.33.0
Date: Thu, 13 Oct 2016 14:03:07 +0000
Message-ID: <19516.patch.47dec66bf897@nixpkgs.nixlore.dev>
In-Reply-To: <19516@nixpkgs.nixlore.dev>
References: <19516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19516/commits/47dec66bf8975c096df3376e5f9a5c804bde3510
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/flow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
index 723c6eb26bb2..7e2426bc8f91 100644
--- a/pkgs/development/tools/analysis/flow/default.nix
+++ b/pkgs/development/tools/analysis/flow/default.nix
@@ -3,14 +3,14 @@
 with lib;
 
 stdenv.mkDerivation rec {
-  version = "0.32.0";
+  version = "0.33.0";
   name = "flow-${version}";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "flow";
     rev = "v${version}";
-    sha256 = "17v2qb9xsjv4lj62x553knnhb7z43y2frzvs0q1hvamw8wyp086h";
+    sha256 = "1m0a4w50x1xx6iii5mdciksmzwlmyd8wjbyaqbf6gr1z7vhzmqwh";
   };
 
   installPhase = ''
