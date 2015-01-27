From: "Nikita Karetnikov" <nikita@karetnikov.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskell-yesod: update to version 1.4.1.4
Date: Tue, 27 Jan 2015 23:04:39 +0000
Message-ID: <6009.patch.a2f6a768f2d1@nixpkgs.nixlore.dev>
In-Reply-To: <6009@nixpkgs.nixlore.dev>
References: <6009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6009/commits/a2f6a768f2d1bdfe4b0e37b435cf41b877f89249
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/yesod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/yesod/default.nix b/pkgs/development/libraries/haskell/yesod/default.nix
index 04b4ebee52f1..4b5679512a9f 100644
--- a/pkgs/development/libraries/haskell/yesod/default.nix
+++ b/pkgs/development/libraries/haskell/yesod/default.nix
@@ -9,8 +9,8 @@
 
 cabal.mkDerivation (self: {
   pname = "yesod";
-  version = "1.4.1.1";
-  sha256 = "0p95f6gjpcl28ysl82hbyxh7fjql6lr5csndmnrd264h2pd88pxx";
+  version = "1.4.1.4";
+  sha256 = "1av6s5nanq5y9fqlzq2yq95989gg1fyqlpzg6y5pl4dcc45srm1x";
   buildDepends = [
     aeson blazeHtml blazeMarkup conduitExtra dataDefault fastLogger
     monadControl monadLogger safe semigroups shakespeare
