From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rundeck: 6.4.0 -> 6.4.1
Date: Mon, 28 Dec 2026 10:07:16 +0000
Message-ID: <608401.patch.fc738a0975db@nixpkgs.nixlore.dev>
In-Reply-To: <608401@nixpkgs.nixlore.dev>
References: <608401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608401/commits/fc738a0975db8468e38258e85a79aa32c9a9db85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 350cc6dcc482325b869a7e8e58940132ef85e9bc)
---
 pkgs/by-name/ru/rundeck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rundeck/package.nix b/pkgs/by-name/ru/rundeck/package.nix
index 573c65cfb61a..ebee309ae560 100644
--- a/pkgs/by-name/ru/rundeck/package.nix
+++ b/pkgs/by-name/ru/rundeck/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rundeck";
-  version = "6.4.0-20261209";
+  version = "6.4.1-20261221";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://packagecloud.io/pagerduty/rundeck/packages/java/org.rundeck/rundeck-${finalAttrs.version}.war/artifacts/rundeck-${finalAttrs.version}.war/download?distro_version_id=167";
-    hash = "sha256-/n3UaK4meOvZk0LW8BwFRxMquxMMgqCCu/hNpk+z6KE=";
+    hash = "sha256-TwbfBY/ykUelZ430/pnGjHCTNtSZotsvDYpTjC8H50Q=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
