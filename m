From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vaultwarden.webvault: 2026.10.1+0 -> 2026.11.5+0
Date: Mon, 21 Dec 2026 06:35:52 +0000
Message-ID: <605359.patch.3fe7e6026e67@nixpkgs.nixlore.dev>
In-Reply-To: <605359@nixpkgs.nixlore.dev>
References: <605359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605359/commits/3fe7e6026e67e3677ae90fcf511875ca177cafa8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vaultwarden/vw_web_builds/compare/v2026.10.1+0...v2026.11.5+0
(cherry picked from commit 089dcadf7e659f8e2ea455522ed518d1d2389726)
---
 pkgs/by-name/va/vaultwarden/webvault.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
index 6e4bf17502e4..1a6cd6187197 100644
--- a/pkgs/by-name/va/vaultwarden/webvault.nix
+++ b/pkgs/by-name/va/vaultwarden/webvault.nix
@@ -10,17 +10,17 @@
 
 buildNpmPackage rec {
   pname = "vaultwarden-webvault";
-  version = "2026.10.1+0";
+  version = "2026.11.5+0";
 
   src = fetchFromGitHub {
     owner = "vaultwarden";
     repo = "vw_web_builds";
     tag = "v${version}";
-    hash = "sha256-xsWCHYCfzpSXs0QyiUl3BDoKXE/Wy1X+ed5jtmuVWlU=";
+    hash = "sha256-XGyP+ZeOFMhXexx1fnpsXg/Q1PIHW454K/VFMJeiaQQ=";
   };
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-6x1qc8cVuBdvZ2W133ajYOKpUz29qda5cECmNvlS9rg=";
+  npmDepsHash = "sha256-3fBgzHlvaltiWGQFGrWhIATZ4Qc0KVZDIsdGCi4UGmQ=";
 
   nativeBuildInputs = [
     python3
