From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toppra: 0.6.9 -> 0.6.11
Date: Mon, 28 Dec 2026 02:57:46 +0000
Message-ID: <608317.patch.af90567f3553@nixpkgs.nixlore.dev>
In-Reply-To: <608317@nixpkgs.nixlore.dev>
References: <608317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608317/commits/af90567f35532b340da084198fa3feaaed1aad66
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hungpham2511/toppra/compare/0.6.9...0.6.11

Changelog: https://github.com/hungpham2511/toppra/blob/0.6.11/HISTORY.md
---
 pkgs/by-name/to/toppra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/toppra/package.nix b/pkgs/by-name/to/toppra/package.nix
index 77a40669c4e3..aecfad10fe11 100644
--- a/pkgs/by-name/to/toppra/package.nix
+++ b/pkgs/by-name/to/toppra/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "toppra";
-  version = "0.6.9";
+  version = "0.6.11";
 
   src = fetchFromGitHub {
     owner = "hungpham2511";
     repo = "toppra";
     tag = finalAttrs.version;
-    hash = "sha256-MD3m8vLLW3AUXXp5z5i8svEkvXMtDZH5kRDHhgHd4po=";
+    hash = "sha256-/dlfdaX6jXctNj9Ax5hX/thN4ecraCMDZVIpvao0bpM=";
   };
 
   sourceRoot = "source/cpp";
