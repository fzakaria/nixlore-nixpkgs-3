From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] all-cabal-hashes: update to Hackage at 2019-03-16T02:33:50Z
Date: Sat, 16 Mar 2019 11:12:54 +0000
Message-ID: <57749.patch.5a93a33c81c1@nixpkgs.nixlore.dev>
In-Reply-To: <57749@nixpkgs.nixlore.dev>
References: <57749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57749/commits/5a93a33c81c1d75644705c7dcd78d9e9b3ce1a85
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index b167069cd893..17b83b94aa83 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/f59e85c25b8e9f07459338884e25d16752839b54.tar.gz";
-  sha256 = "0yapmana2kzsixmgghj76w3s546d258rbzw7qmfqhi6bxyhc6a86";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/b9a84642e423be98c8629aace783b78dc9f40439.tar.gz";
+  sha256 = "08yj9vm62b40mwg51qwz6hz7ird7fmd08881wp2c7c2njqlaj84y";
 }
