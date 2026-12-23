From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iets: 0.4.1 -> 0.5.0
Date: Wed, 23 Dec 2026 23:03:32 +0000
Message-ID: <606686.patch.dc7480743f24@nixpkgs.nixlore.dev>
In-Reply-To: <606686@nixpkgs.nixlore.dev>
References: <606686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606686/commits/dc7480743f24f9edea783d90790f4622872597fa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numtide/iets/compare/v0.4.1...v0.5.0

Changelog: https://github.com/numtide/iets/releases/tag/v0.5.0
---
 pkgs/by-name/ie/iets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ie/iets/package.nix b/pkgs/by-name/ie/iets/package.nix
index bee0b96aa320..15eb5f2ea560 100644
--- a/pkgs/by-name/ie/iets/package.nix
+++ b/pkgs/by-name/ie/iets/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iets";
-  version = "0.4.1";
+  version = "0.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "numtide";
     repo = "iets";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FI3c+i5BoDun5RAau5B2UBN7LSO9jfOPNPmHcq51Tio=";
+    hash = "sha256-YNp19nYYbH9I+uNQUqLJvmdFiwEiVm0NWLC/Ar4QepM=";
   };
 
-  cargoHash = "sha256-UpmGExUrAiQPfAgrzXrGkf3ZXT3gIpnOVCpkdQAa8qs=";
+  cargoHash = "sha256-IN3mH+Z8tvveOAuSptfJgCcbyRYcTdd22cJ8/eJRrdI=";
 
   nativeBuildInputs = [
     pkg-config
