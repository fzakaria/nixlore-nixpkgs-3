From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] radicle-node-unstable: 1.10.3 -> 1.11.0
Date: Wed, 23 Dec 2026 23:35:41 +0000
Message-ID: <606702.patch.3d101fc27a21@nixpkgs.nixlore.dev>
In-Reply-To: <606702@nixpkgs.nixlore.dev>
References: <606702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606702/commits/3d101fc27a211dbec0784d141afa31c9cc9413a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md
(cherry picked from commit f5dda711feb03e6d6608dd477222893a1d2e04e1)
---
 pkgs/by-name/ra/radicle-node-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node-unstable/package.nix b/pkgs/by-name/ra/radicle-node-unstable/package.nix
index 7af2d152a32c..e8aa3d9ad97e 100644
--- a/pkgs/by-name/ra/radicle-node-unstable/package.nix
+++ b/pkgs/by-name/ra/radicle-node-unstable/package.nix
@@ -1,9 +1,9 @@
 { radicle-node }:
 
 radicle-node.override {
-  version = "1.10.3";
-  srcHash = "sha256-xbVu+s4TQMc6fA8iUNq01y5lDxfC76Pwe6Z2rqA6C5Q=";
-  cargoHash = "sha256-zQ6XnDJt3pek0WzC0J8PY111LGuzZeSCZ1QxwYAhPWw=";
+  version = "1.11.0";
+  srcHash = "sha256-HhhCCUqmgrqnEyHB9JNr4tJsMTaTTVIYuLWLrNl1n0Q=";
+  cargoHash = "sha256-GepbFRGdaIR9YQjJzq0Toguds0VVu0MUTZ0H7V1oPak=";
   updateScriptExtraArgs = [
     "--version=unstable"
     "--override-filename=pkgs/by-name/ra/radicle-node-unstable/package.nix"
