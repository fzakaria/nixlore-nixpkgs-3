From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] balena-cli: 26.3.3 -> 26.3.7
Date: Wed, 30 Dec 2026 22:40:24 +0000
Message-ID: <609594.patch.18f583515264@nixpkgs.nixlore.dev>
In-Reply-To: <609594@nixpkgs.nixlore.dev>
References: <609594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609594/commits/18f583515264b326144c5fda857828b07c257669
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/balena-io/balena-cli/compare/v26.3.3...v26.3.7

Changelog: https://github.com/balena-io/balena-cli/blob/v26.3.7/CHANGELOG.md
---
 pkgs/by-name/ba/balena-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index 2e3bfb785526..f83e61478159 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "balena-cli";
-  version = "26.3.3";
+  version = "26.3.7";
 
   nodejs = nodejs_24;
 
@@ -22,10 +22,10 @@ buildNpmPackage (finalAttrs: {
     owner = "balena-io";
     repo = "balena-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TkamChvicaVzTYFRRw592gjW2xuW4zIn/qErdX8WV78=";
+    hash = "sha256-iXBU5Cs8OSE/Y0hzx9Ki1Ayhowov+kuB2ROeahi8uOg=";
   };
 
-  npmDepsHash = "sha256-951VaF2symmMRNnC6q5Vyi4hkewEcDV/4r9qxyM+JUM=";
+  npmDepsHash = "sha256-3qnjN1lAAGaWRpZgRW28D6mv1U1dcQCF6I/rgh8r3zU=";
 
   makeCacheWritable = true;
 
