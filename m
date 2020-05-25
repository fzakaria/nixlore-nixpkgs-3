From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] hackage2nix: update the set of broken packages to fix evaluation
Date: Mon, 25 May 2020 00:27:02 +0000
Message-ID: <88841.patch.13b89bd59148@nixpkgs.nixlore.dev>
In-Reply-To: <88841@nixpkgs.nixlore.dev>
References: <88841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841/commits/13b89bd591489a7bcd994bcc3947c7ebea804223
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-hackage2nix.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 1cb5786658ef..987ccc69010d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4922,6 +4922,7 @@ broken-packages:
   - fingertree-tf
   - finitary
   - finitary-derive
+  - finitary-optics
   - FiniteMap
   - firefly-example
   - first-and-last
@@ -8546,6 +8547,7 @@ broken-packages:
   - postgres-embedded
   - postgres-tmp
   - postgres-websockets
+  - postgresql-libpq-notify
   - postgresql-lo-stream
   - postgresql-named
   - postgresql-query
@@ -10223,7 +10225,6 @@ broken-packages:
   - tldr
   - tls-extra
   - tlynx
-  - tmp-postgres
   - tn
   - to-haskell
   - to-string-class
