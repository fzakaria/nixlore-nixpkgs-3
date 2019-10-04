From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Link upstream issue about stlfacadeSupport defaulting false
Date: Fri, 04 Oct 2019 08:27:14 +0000
Message-ID: <70372.patch.94eafa02bf2a@nixpkgs.nixlore.dev>
In-Reply-To: <70372@nixpkgs.nixlore.dev>
References: <70372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70372/commits/94eafa02bf2a334b713e6814452e3c6182fadd84
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gaia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gaia/default.nix b/pkgs/development/libraries/gaia/default.nix
index d35feb62158a..341c4ad911c1 100644
--- a/pkgs/development/libraries/gaia/default.nix
+++ b/pkgs/development/libraries/gaia/default.nix
@@ -9,7 +9,7 @@
 , qt4
 , python
 , pythonSupport ? true
-# Default to false since it brakes the build
+# Default to false since it breaks the build, see https://github.com/MTG/gaia/issues/11
 , stlfacadeSupport ? false
 , assertsSupport ? true
 , cyclopsSupport ? true
