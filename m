From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-node-unstable: 1.11.0 -> 1.12.0-rc.4
Date: Tue, 29 Dec 2026 13:48:17 +0000
Message-ID: <608935.patch.ef99ea303e58@nixpkgs.nixlore.dev>
In-Reply-To: <608935@nixpkgs.nixlore.dev>
References: <608935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608935/commits/ef99ea303e584c7edbcf4cf9a1c54d76994c315e
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-node-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node-unstable/package.nix b/pkgs/by-name/ra/radicle-node-unstable/package.nix
index e8aa3d9ad97e..0e3d27a7da53 100644
--- a/pkgs/by-name/ra/radicle-node-unstable/package.nix
+++ b/pkgs/by-name/ra/radicle-node-unstable/package.nix
@@ -1,9 +1,9 @@
 { radicle-node }:
 
 radicle-node.override {
-  version = "1.11.0";
-  srcHash = "sha256-HhhCCUqmgrqnEyHB9JNr4tJsMTaTTVIYuLWLrNl1n0Q=";
-  cargoHash = "sha256-GepbFRGdaIR9YQjJzq0Toguds0VVu0MUTZ0H7V1oPak=";
+  version = "1.12.0-rc.4";
+  srcHash = "sha256-Ua8RiIAoUGBjGPp1mzxLG5tXg2oqO5K/s3HPoApXKdk=";
+  cargoHash = "sha256-mxzNhildfyht1r2arIm8g3AhB/BLHFS2F6htaFGuH9E=";
   updateScriptExtraArgs = [
     "--version=unstable"
     "--override-filename=pkgs/by-name/ra/radicle-node-unstable/package.nix"
