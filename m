From: "Vincent Weisner" <vincentweisner@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lib/systems: Added missing semicolons
Date: Thu, 01 Nov 2018 14:04:10 +0000
Message-ID: <49588.patch.e7d2ea13e1b0@nixpkgs.nixlore.dev>
In-Reply-To: <49588@nixpkgs.nixlore.dev>
References: <49588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49588/commits/e7d2ea13e1b0497fd0da87c2e8d34730a022024a
X-GitHub-Login: vincrusher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index c9c6c5039043..acd673df666f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -116,7 +116,7 @@ rec {
   aarch64be-embedded = {
     config = "aarch64_be-none-elf";
     libc = "newlib";
-  }
+  };
 
   ppc-embedded = {
     config = "powerpc-none-eabi";
@@ -131,7 +131,7 @@ rec {
   alpha-embedded = {
     config = "alpha-elf";
     libc = "newlib";
-  }
+  };
 
   i686-embedded = {
     config = "i686-elf";
