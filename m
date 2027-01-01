From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] paseo: 0.21.1 -> 0.21.3
Date: Fri, 01 Jan 2027 09:52:31 +0000
Message-ID: <610097.patch.8fab46e7cb49@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/8fab46e7cb49a422f0664d10df28adad2569c2e0
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.21.1...v0.21.3

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.21.3/CHANGELOG.md

(cherry picked from commit c4a4e423e6a81d9e44e3f5a4a9641136d623a3df)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 2a46bf4ef402..30d9e36c9c05 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.21.1";
+  version = "0.21.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cm/ZcsHvMEnJLBOz0CMY3e4I87odjjBEFo8KctQZBqM=";
+    hash = "sha256-mFcIvPrga7uQy8DCYXMCYx5Cn5HBoZEaVPnbFikZza4=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-0WZjMAqJFtpfnIPSFVC7DUAZNgBCVFOJZv2NZoF3PLE=";
+  npmDepsHash = "sha256-49pKElP1j7KV/HbTSo6anLHRvrSGDEg1A3QyE6j8oEo=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
