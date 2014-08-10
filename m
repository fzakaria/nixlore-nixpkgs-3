From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/51] haskell-sizes: update to 2.3.2
Date: Sun, 10 Aug 2014 01:43:44 +0000
Message-ID: <3511.patch.5258db2479a2@nixpkgs.nixlore.dev>
In-Reply-To: <3511@nixpkgs.nixlore.dev>
References: <3511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3511/commits/5258db2479a26685e4ad8c7ee0b395a839a383a5
X-GitHub-Login: meisternu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/sizes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/sizes/default.nix b/pkgs/tools/system/sizes/default.nix
index c8c983b41704..a20a40f701c2 100644
--- a/pkgs/tools/system/sizes/default.nix
+++ b/pkgs/tools/system/sizes/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "sizes";
-  version = "2.3.1.1";
-  sha256 = "1k7rvcj5sp30zwm16wnsw40y4rkqnfxlrl3ridqhp91q8286qjbs";
+  version = "2.3.2";
+  sha256 = "0xns0xl3khks1jvsmxh0nqf1saxs7qscvkbcg4270pp7n6lziqdg";
   isLibrary = false;
   isExecutable = true;
   buildDepends = [
