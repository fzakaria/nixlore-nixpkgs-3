From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-node: 1.11.0 -> 1.12.0
Date: Wed, 30 Dec 2026 21:12:32 +0000
Message-ID: <609577.patch.bf1defd49234@nixpkgs.nixlore.dev>
In-Reply-To: <609577@nixpkgs.nixlore.dev>
References: <609577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609577/commits/bf1defd49234f8e9de0912fd2d27247fb95ca7f5
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-node/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 39847db5e609..d530073ce023 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -18,9 +18,9 @@
   versionCheckHook,
   nix-update-script,
 
-  version ? "1.11.0",
-  srcHash ? "sha256-HhhCCUqmgrqnEyHB9JNr4tJsMTaTTVIYuLWLrNl1n0Q=",
-  cargoHash ? "sha256-GepbFRGdaIR9YQjJzq0Toguds0VVu0MUTZ0H7V1oPak=",
+  version ? "1.12.0",
+  srcHash ? "sha256-hImYypRo+H3b5yqyvXPjBbZarmafm/Qo8LxgbJvhcLc=",
+  cargoHash ? "sha256-mxzNhildfyht1r2arIm8g3AhB/BLHFS2F6htaFGuH9E=",
   updateScriptExtraArgs ? [ ],
   updateScript ? nix-update-script { extraArgs = updateScriptExtraArgs; },
 }:
