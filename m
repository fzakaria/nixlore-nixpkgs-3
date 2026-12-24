From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] clairvoyant: 3.1.12 -> 3.1.14
Date: Thu, 24 Dec 2026 09:41:06 +0000
Message-ID: <606832.patch.9518bbc58e0b@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/9518bbc58e0b772fb6389d13abf9903882ee5a5e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094106.R6n0krsf8sNhh6oYNVpLphXtEpHDWu2p2DHbP3p3pRM@z>

changelog: https://github.com/cassidyjames/clairvoyant/releases/tag/3.1.14

diff: https://github.com/cassidyjames/clairvoyant/compare/3.1.12...3.1.14
(cherry picked from commit 14b6c7cc9d6d826b273bc5af5c907b1c7467cafb)
---
 pkgs/by-name/cl/clairvoyant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clairvoyant/package.nix b/pkgs/by-name/cl/clairvoyant/package.nix
index 4a1f59df74fb..ac5fb11a2c6c 100644
--- a/pkgs/by-name/cl/clairvoyant/package.nix
+++ b/pkgs/by-name/cl/clairvoyant/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clairvoyant";
-  version = "3.1.12";
+  version = "3.1.14";
 
   src = fetchFromGitHub {
     owner = "cassidyjames";
     repo = "clairvoyant";
     rev = finalAttrs.version;
-    hash = "sha256-3TdtSa8RQkeUvw+oesHruyy7S/WnsX7FXWnDLowbEkg=";
+    hash = "sha256-yO1eYtORuYLdP/Z/wGx1Crt+TmtaIuC6Yy6xYY9tuzk=";
   };
 
   nativeBuildInputs = [
