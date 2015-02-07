From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] haskell-distributed-process-monad-control: version bump
Date: Sat, 07 Feb 2015 19:30:06 +0000
Message-ID: <6220.patch.ca7c4c2b5cf6@nixpkgs.nixlore.dev>
In-Reply-To: <6220@nixpkgs.nixlore.dev>
References: <6220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6220/commits/ca7c4c2b5cf60db852e76cac83fb785afc563c9e
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure
---
 .../haskell/distributed-process-monad-control/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/distributed-process-monad-control/default.nix b/pkgs/development/libraries/haskell/distributed-process-monad-control/default.nix
index 14adad138441..d8de329a7deb 100644
--- a/pkgs/development/libraries/haskell/distributed-process-monad-control/default.nix
+++ b/pkgs/development/libraries/haskell/distributed-process-monad-control/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "distributed-process-monad-control";
-  version = "0.5.0";
-  sha256 = "1ja6xwdpssm7wafv2id6c3f49iw7pkks2smk6l1n1dxkh029z8nk";
+  version = "0.5.1";
+  sha256 = "01sdzmb8izsycxshhsg0pbx0mgn10y41df1dj1s66ish0qszw07m";
   buildDepends = [
     distributedProcess monadControl transformers transformersBase
   ];
