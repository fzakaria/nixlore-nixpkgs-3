From: "tv" <tv@shackspace.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] journal-mailer: camelCasify attribute name
Date: Fri, 26 Dec 2014 15:44:11 +0000
Message-ID: <5478.patch.ce100a5d5879@nixpkgs.nixlore.dev>
In-Reply-To: <5478@nixpkgs.nixlore.dev>
References: <5478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5478/commits/ce100a5d58799e65684ad948db70638c311369b3
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index a9776377bd3c..7149db4f8aa4 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -3178,7 +3178,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   jailbreakCabal = callPackage ../development/tools/haskell/jailbreak-cabal {};
 
-  journal-mailer = callPackage ../tools/system/journal-mailer {};
+  journalMailer = callPackage ../tools/system/journal-mailer {};
 
   keter = callPackage ../development/tools/haskell/keter {};
 
