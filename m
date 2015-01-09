From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript release 0.6.3
Date: Fri, 09 Jan 2015 00:28:08 +0000
Message-ID: <5651.patch.61edf184e707@nixpkgs.nixlore.dev>
In-Reply-To: <5651@nixpkgs.nixlore.dev>
References: <5651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5651/commits/61edf184e7076fbaa6b6c3563e1e5fb01d537f72
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/purescript/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/purescript/default.nix b/pkgs/development/libraries/haskell/purescript/default.nix
index 4fa383337c4a..fd6fe516de79 100644
--- a/pkgs/development/libraries/haskell/purescript/default.nix
+++ b/pkgs/development/libraries/haskell/purescript/default.nix
@@ -7,8 +7,8 @@
 
 cabal.mkDerivation (self: {
   pname = "purescript";
-  version = "0.6.2";
-  sha256 = "1zf2yyk3rdwk5992fhvqyd7b5w7mkzjcc0iyp75bscnjsggs31k0";
+  version = "0.6.3";
+  sha256 = "0hd6aslsfw2jd06wyfzi1kr86vfj91ywvgl9rv9cyawzczk7l7v4";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
