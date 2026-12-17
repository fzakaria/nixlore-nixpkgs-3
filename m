From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] forgejo-lts: 15.0.13 -> 15.0.14
Date: Thu, 17 Dec 2026 21:17:15 +0000
Message-ID: <603932.patch.9b18532846d9@nixpkgs.nixlore.dev>
In-Reply-To: <603932@nixpkgs.nixlore.dev>
References: <603932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603932/commits/9b18532846d9a4d594a1b18d36d361209af034b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v15.0.14

(cherry picked from commit 09bc41b830a0e1d38cded4bb9095204786cf956c)
---
 pkgs/by-name/fo/forgejo/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 79be24e00100..cff30adcdd58 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "15.0.13";
-  hash = "sha256-RGUetq1pFH56LVjHT4F5gzDNAX7T4IPUea7zKi3fEKI=";
+  version = "15.0.14";
+  hash = "sha256-uq7YQgALk6fMHlUDiMralq/fpfryRhxO+dsyMMslEfs=";
   npmDepsHash = "sha256-WEEIcmv844ekkBvoEgKqEtbo310H151nWzzsuu1XT/Q=";
-  vendorHash = "sha256-XRIv7DUvqpDnLLEobMxbNIEKDMZdd74QQATK1hJtyeM=";
+  vendorHash = "sha256-gJjun9mobdxFGSutuDD9sPPvtIG3OiAmCkltMC2QPWY=";
   lts = true;
   nixUpdateExtraArgs = [
     "--override-filename"
