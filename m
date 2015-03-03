From: "Aistis Raulinaitis" <sheganinans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] purescript version bump
Date: Tue, 03 Mar 2015 05:04:50 +0000
Message-ID: <6638.patch.46b4a38a5250@nixpkgs.nixlore.dev>
In-Reply-To: <6638@nixpkgs.nixlore.dev>
References: <6638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6638/commits/46b4a38a52509838757fa8937951575457e77ffa
X-GitHub-Login: sheganinans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/purescript/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/purescript/default.nix b/pkgs/development/libraries/haskell/purescript/default.nix
index fd6fe516de79..ec3e3f8052d9 100644
--- a/pkgs/development/libraries/haskell/purescript/default.nix
+++ b/pkgs/development/libraries/haskell/purescript/default.nix
@@ -7,8 +7,8 @@
 
 cabal.mkDerivation (self: {
   pname = "purescript";
-  version = "0.6.3";
-  sha256 = "0hd6aslsfw2jd06wyfzi1kr86vfj91ywvgl9rv9cyawzczk7l7v4";
+  version = "0.6.8";
+  sha256 = "02bcy8qfcsaxz0ygcajskj9dmpyl291vgvjp0jlrjsfcv8ym4izl";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
