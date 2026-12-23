From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitlint-rs: 0.2.4 -> 0.2.6
Date: Wed, 23 Dec 2026 23:05:36 +0000
Message-ID: <606688.patch.0900ca85841e@nixpkgs.nixlore.dev>
In-Reply-To: <606688@nixpkgs.nixlore.dev>
References: <606688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606688/commits/0900ca85841e5c62f16eaf81f2d2096ca32515b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitlint-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commitlint-rs/package.nix b/pkgs/by-name/co/commitlint-rs/package.nix
index 4d4a39941736..c41a05fed0cc 100644
--- a/pkgs/by-name/co/commitlint-rs/package.nix
+++ b/pkgs/by-name/co/commitlint-rs/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "commitlint-rs";
-  version = "0.2.4";
+  version = "0.2.6";
 
   src = fetchFromGitHub {
     owner = "KeisukeYamashita";
     repo = "commitlint-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z9DQfUXYjPWMfCv2jHsXwr3Fg2tEfkD5dU1t8+Kw7eA=";
+    hash = "sha256-YVpxgthxjHgDqL5U7kSL6SZvoGLjiNAYBCcQS3BnULY=";
   };
 
-  cargoHash = "sha256-s8prPnyiYCyaR+jMo1DXpBi9FgD/2ovF3dffZQuMNmo=";
+  cargoHash = "sha256-6EAN9iG6ubDeK7U0ZV7Q5Y/tlf7J1BVXCRmKugiQWoM=";
 
   passthru = {
     tests.version = testers.testVersion { package = commitlint-rs; };
