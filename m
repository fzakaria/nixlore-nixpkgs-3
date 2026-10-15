From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcegit: 2026.21 -> 2026.26
Date: Thu, 15 Oct 2026 04:29:28 +0000
Message-ID: <574243.patch.5b94060afc24@nixpkgs.nixlore.dev>
In-Reply-To: <574243@nixpkgs.nixlore.dev>
References: <574243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574243/commits/5b94060afc24be0a961e55aa1f49e15c8c6faf90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcegit/deps.json   | 4 ++--
 pkgs/by-name/so/sourcegit/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sourcegit/deps.json b/pkgs/by-name/so/sourcegit/deps.json
index c41a7dcc155a..f82e2e38498f 100644
--- a/pkgs/by-name/so/sourcegit/deps.json
+++ b/pkgs/by-name/so/sourcegit/deps.json
@@ -241,8 +241,8 @@
   },
   {
     "pname": "StbImageSharp",
-    "version": "2.30.15",
-    "hash": "sha256-Wvc6uAKOsOx3D2/P3PKDs2KdogRNOBzXli/fwNv15E4="
+    "version": "2.30.16",
+    "hash": "sha256-e8acj+iix2TQfeMgqiAJuxVgOSiuAEzeRWhsAQbKhJs="
   },
   {
     "pname": "System.ClientModel",
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index daa8a181f04e..81dd94345d65 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -22,13 +22,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "sourcegit";
-  version = "2026.21";
+  version = "2026.26";
 
   src = fetchFromGitHub {
     owner = "sourcegit-scm";
     repo = "sourcegit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QKelsfqnmK3q0wnXgkB4UtK9eWRlbE3xJiGf+pwW6bw=";
+    hash = "sha256-pR102iFX9/7YTkDxanVweuUnr2UsYSqaMT9ZoS5dBms=";
     fetchSubmodules = true;
   };
 
