From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cleanuparr: 2.11.3 -> 2.11.5
Date: Tue, 29 Dec 2026 11:09:30 +0000
Message-ID: <608880.patch.9d7a34f415dc@nixpkgs.nixlore.dev>
In-Reply-To: <608880@nixpkgs.nixlore.dev>
References: <608880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608880/commits/9d7a34f415dc64bf7373d18a8793918abe42e52f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cl/cleanuparr/cleanuparr-deps.json        | 20 +++++++++++++++++++
 pkgs/by-name/cl/cleanuparr/package.nix        |  4 ++--
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json b/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json
index 9d4af7e92157..fe5037db0e25 100644
--- a/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json
+++ b/pkgs/by-name/cl/cleanuparr/cleanuparr-deps.json
@@ -4,6 +4,11 @@
     "version": "4.0.3",
     "hash": "sha256-BxXHAjIV2xBuRPUezzC+5jhaHiQhgnqTk1k1ko3D6Ds="
   },
+  {
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
+  },
   {
     "pname": "CliWrap",
     "version": "3.10.0",
@@ -24,6 +29,11 @@
     "version": "2026.2.0",
     "hash": "sha256-409CskrdaICXUplGs9sNplfTJfYElllVwIQwoDWfdmk="
   },
+  {
+    "pname": "MailKit",
+    "version": "4.18.2",
+    "hash": "sha256-y/cZhRYPJK6AorAgqWhweCoWBr2mzxEw/lXXNbKdI1U="
+  },
   {
     "pname": "Microsoft.AspNetCore.Authentication.JwtBearer",
     "version": "10.0.1",
@@ -419,6 +429,11 @@
     "version": "17.7.2",
     "hash": "sha256-hQE07TCgcQuyu9ZHVq2gPDb0+xe8ECJUdrgh17bJP4o="
   },
+  {
+    "pname": "MimeKit",
+    "version": "4.18.2",
+    "hash": "sha256-AGBgvj6gFnh8UdBAA5WXJMIB9Tj6Akc0h6I9lGo5IM8="
+  },
   {
     "pname": "Mono.TextTemplating",
     "version": "3.0.0",
@@ -644,6 +659,11 @@
     "version": "9.0.0",
     "hash": "sha256-y2gLEMuAy6QfEyNJxABC/ayMWGnwlpX735jsUQLktho="
   },
+  {
+    "pname": "System.Security.Cryptography.Pkcs",
+    "version": "10.0.13",
+    "hash": "sha256-VO0kV46tNLW1DSWQhCQ0MvEXM+J1S4sZbnmdNBjTBKc="
+  },
   {
     "pname": "System.Security.Cryptography.Pkcs",
     "version": "10.0.15",
diff --git a/pkgs/by-name/cl/cleanuparr/package.nix b/pkgs/by-name/cl/cleanuparr/package.nix
index b04e7cfc6b8d..11bb45f77216 100644
--- a/pkgs/by-name/cl/cleanuparr/package.nix
+++ b/pkgs/by-name/cl/cleanuparr/package.nix
@@ -14,7 +14,7 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "cleanuparr";
-  version = "2.11.3";
+  version = "2.11.5";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ buildDotnetModule (finalAttrs: {
     owner = "Cleanuparr";
     repo = "Cleanuparr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q6kD1ycuVsM+90I6kWRpVpEGStEYGWE6Snhc2gUdIwM=";
+    hash = "sha256-zRxXvwhSwYAx4XJS27Nkx7QoLbMku1drcH1pUF8xvqo=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
