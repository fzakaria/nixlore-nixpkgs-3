From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.tart: unmark as broken
Date: Sat, 16 May 2020 20:01:51 +0000
Message-ID: <87972.patch.6f9d2f576ad7@nixpkgs.nixlore.dev>
In-Reply-To: <87972@nixpkgs.nixlore.dev>
References: <87972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87972/commits/6f9d2f576ad7db5df8d118ef8c0126a2482805b4
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependency issues for this package have been fixed in the latest release.
See https://github.com/jtdaugherty/tart/issues/10
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index a30e4d93e6a5..b751a2cd9cab 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -9855,7 +9855,6 @@ broken-packages:
   - tapioca
   - tar-bytestring
   - target
-  - tart
   - task
   - task-distribution
   - taskell
