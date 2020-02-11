From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/52] hackage2nix: update list of broken packages
Date: Tue, 11 Feb 2020 11:36:17 +0000
Message-ID: <79819.patch.79e53ba25228@nixpkgs.nixlore.dev>
In-Reply-To: <79819@nixpkgs.nixlore.dev>
References: <79819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79819/commits/79e53ba252284bc20896b0a3ac208cb1411d9fc2
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 7654463c911c..f69e068d6370 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3628,6 +3628,7 @@ broken-packages:
   - collections
   - collections-api
   - collections-base-instances
+  - Color
   - color-counter
   - colorless
   - colorless-http-client
@@ -6390,6 +6391,7 @@ broken-packages:
   - ivory-serialize
   - ivory-stdlib
   - ivy-web
+  - ix
   - ixdopp
   - ixmonad
   - ixshader
@@ -8333,6 +8335,7 @@ broken-packages:
   - reform-happstack
   - reform-hsp
   - reformat
+  - refractor
   - refresht
   - refurb
   - reg-alloc
@@ -8469,6 +8472,7 @@ broken-packages:
   - riot
   - risc386
   - riscv-isa
+  - Ritt-Wu
   - rivers
   - rivet
   - rivet-migration
@@ -8533,6 +8537,7 @@ broken-packages:
   - rungekutta
   - runmany
   - runtime-arbitrary
+  - rv
   - rws
   - RxHaskell
   - s-expression
@@ -9787,6 +9792,7 @@ broken-packages:
   - unittyped
   - unity-testresult-parser
   - unitym-yesod
+  - universal
   - universe-th
   - unix-fcntl
   - unix-handle
