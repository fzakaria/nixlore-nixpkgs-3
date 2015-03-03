From: "Aistis Raulinaitis" <sheganinans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript bump
Date: Tue, 03 Mar 2015 05:04:24 +0000
Message-ID: <6637.patch.b8682ffdf6d5@nixpkgs.nixlore.dev>
In-Reply-To: <6637@nixpkgs.nixlore.dev>
References: <6637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6637/commits/b8682ffdf6d5d33c117fcf777016555489e88362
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
