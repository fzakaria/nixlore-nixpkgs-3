From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arping: 2.29 -> 2.30
Date: Mon, 28 Dec 2026 15:33:45 +0000
Message-ID: <608540.patch.bfa7f499ab00@nixpkgs.nixlore.dev>
In-Reply-To: <608540@nixpkgs.nixlore.dev>
References: <608540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608540/commits/bfa7f499ab000a6036173c6fedb54774e6726449
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arping/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arping/package.nix b/pkgs/by-name/ar/arping/package.nix
index 061f16a80645..69cfcf33a571 100644
--- a/pkgs/by-name/ar/arping/package.nix
+++ b/pkgs/by-name/ar/arping/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "arping";
-  version = "2.29";
+  version = "2.30";
 
   src = fetchFromGitHub {
     owner = "ThomasHabets";
     repo = "arping";
     tag = "arping-${finalAttrs.version}";
-    hash = "sha256-ClbSrV+TjdkvJ2KfchDkjG8c3KotqNkGnoRBy33Bx1o=";
+    hash = "sha256-oJhgwUW9CH0AZFB4Q5ioUZu8ann0ElZk9M8Ysz/BdRU=";
   };
 
   nativeBuildInputs = [
