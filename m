From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aver: 0.39.0 -> 0.40.0
Date: Tue, 22 Dec 2026 04:12:43 +0000
Message-ID: <605846.patch.732eeabbd240@nixpkgs.nixlore.dev>
In-Reply-To: <605846@nixpkgs.nixlore.dev>
References: <605846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605846/commits/732eeabbd2400a0c41ecd4f87bcc5d644d5a0f9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/aver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/aver/package.nix b/pkgs/by-name/av/aver/package.nix
index 58b3bfe3c9bc..9279e2c427f0 100644
--- a/pkgs/by-name/av/aver/package.nix
+++ b/pkgs/by-name/av/aver/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aver";
-  version = "0.39.0";
+  version = "0.40.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasisz";
     repo = "aver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kd6O1xqoSAQgHEp+lg+kM9Xb6gKQMBOMdLmvbqjoNRw=";
+    hash = "sha256-IrnqpzKxQLNhs+iM5b6vsVFJIY7shLRQ23rqfFkeaCI=";
   };
 
-  cargoHash = "sha256-emzpoM67FUzpJkbVQJmmM+wLAO2nVVwfAu5n7f0BoiI=";
+  cargoHash = "sha256-7q135aqK4u5RPgFlXjOtD8t3QbS4cpPYbNWje5KoGLE=";
 
   cargoBuildFlags = [
     "--workspace"
