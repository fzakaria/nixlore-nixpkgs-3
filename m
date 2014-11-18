From: "Tim Dysinger" <tim@dysinger.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purescript-0.6.1 release
Date: Tue, 18 Nov 2014 07:59:52 +0000
Message-ID: <5024.patch.d9f94dc51d68@nixpkgs.nixlore.dev>
In-Reply-To: <5024@nixpkgs.nixlore.dev>
References: <5024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5024/commits/d9f94dc51d6858a864a37e882532dfa44becd7cd
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/purescript/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/purescript/default.nix b/pkgs/development/libraries/haskell/purescript/default.nix
index 473b5157bcf4..b4a28877ea39 100644
--- a/pkgs/development/libraries/haskell/purescript/default.nix
+++ b/pkgs/development/libraries/haskell/purescript/default.nix
@@ -7,8 +7,8 @@
 
 cabal.mkDerivation (self: {
   pname = "purescript";
-  version = "0.6.0.2";
-  sha256 = "1fkbdpfbx7sywcaybw8y5s3x44xlpkrp24gvl0286kajmciix2f8";
+  version = "0.6.1";
+  sha256 = "0b2alnavqs700b59v8ifyl3qwwialmpwzk8mgiwi0i6n7h0afsm9";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
