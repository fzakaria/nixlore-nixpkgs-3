From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafc-ce: 2.21.0 -> 2.22.0
Date: Thu, 31 Dec 2026 17:33:17 +0000
Message-ID: <609905.patch.07e7c50884c4@nixpkgs.nixlore.dev>
In-Reply-To: <609905@nixpkgs.nixlore.dev>
References: <609905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609905/commits/07e7c50884c40a9ff0c59e8f3e01ca0e3d407f47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yafc-ce/deps.json   | 52 ++++++++++++++---------------
 pkgs/by-name/ya/yafc-ce/package.nix |  4 +--
 2 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ya/yafc-ce/deps.json b/pkgs/by-name/ya/yafc-ce/deps.json
index 6d8d4917037f..c020369d24eb 100644
--- a/pkgs/by-name/ya/yafc-ce/deps.json
+++ b/pkgs/by-name/ya/yafc-ce/deps.json
@@ -36,38 +36,38 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.Analyzers",
-    "version": "5.9.0-1.26328.17",
-    "hash": "sha256-p+9Mmyz0A79U5LUuuPuJ6UaiholPFI7L51Fdgcew9hI="
+    "version": "5.9.0",
+    "hash": "sha256-Oh/37B3mV4HUfJxgdC9xY6TpzpwJxwHNggLe2aINSZU="
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "5.9.0",
-    "hash": "sha256-d+/UcVwkyM1rNvm5KYCi9ahuSntTZI1PHKO3mjkzpCk="
+    "version": "5.13.0",
+    "hash": "sha256-ghi/q90iGZD7H4O8heOJJ682FWErr0+7XVZxzdATkrQ="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "5.9.0",
-    "hash": "sha256-dgLD26oSImjzsmxswN0C65Ik3qlELtJ69cP+VtZDmT8="
+    "version": "5.13.0",
+    "hash": "sha256-hbrZe0CJfHynmSFpN40tBGdsApht6xutT6DG3t6HQaA="
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.11.0",
-    "hash": "sha256-LtwMOSvgnnrJqb5Eitfe2NzDTfyL/aA1+6ME3QuHsWg="
+    "version": "18.13.0",
+    "hash": "sha256-EhuOhvKsGuRUMmmy/BOQ7fApFrhCZP7XPxdoI5VJLA0="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.11.0",
-    "hash": "sha256-/1MSqQk5mBfbireHE56TXAFtZcCnUguJzCbXdcWfTac="
+    "version": "18.13.0",
+    "hash": "sha256-fSDsPWbFCSgoDymlHlie4277iK0U5s6oIJMfNEUW17g="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.11.0",
-    "hash": "sha256-0GvcoaIgSzFC852Y45MaAeC8X1fm9TYZefnCo5gV9Xg="
+    "version": "18.13.0",
+    "hash": "sha256-y8HU1978VOSSNpyrW5TFYrn+uQ+Ijk0UWZYEl6I7vBU="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.11.0",
-    "hash": "sha256-9FCOMysBeMWKtTlNdbt24pIQhd+9GUJi/WTAdp9KjMM="
+    "version": "18.13.0",
+    "hash": "sha256-noEIjcxlGGAoHT8BPRm6P8s1Ek8TRfWxpfKnEpTUas4="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -86,8 +86,8 @@
   },
   {
     "pname": "Serilog",
-    "version": "4.2.0",
-    "hash": "sha256-7f3EpCsEbDxXgsuhE430KVI14p7oDUuCtwRpOCqtnbs="
+    "version": "4.4.2",
+    "hash": "sha256-PRJF4Cs+BwjuNDGCATXFXcnFv5Dk2fBh8E+q2eQ/4l0="
   },
   {
     "pname": "Serilog.Enrichers.Thread",
@@ -96,23 +96,23 @@
   },
   {
     "pname": "Serilog.Sinks.Console",
-    "version": "6.1.1",
-    "hash": "sha256-CfIg4Us4kSMQAn6rU2rsAeE22g6MpFiZdhoZWySpZeY="
+    "version": "6.1.2",
+    "hash": "sha256-QtfqyMogfT8fF4qFNZk3BP8wTqps181WmRlz4G1joR4="
   },
   {
     "pname": "Serilog.Sinks.File",
-    "version": "7.0.0",
-    "hash": "sha256-LxZYUoUPkCjIIVarJilnXnqQiMrFNJtoRilmzTNtUjo="
+    "version": "8.0.0",
+    "hash": "sha256-5O5eKLCH3AUBK9B0C4fRBEgbUjFFKSKQw7mQbzQaETs="
   },
   {
     "pname": "SharpCompress",
-    "version": "0.50.7",
-    "hash": "sha256-EV9BV3QMZpCwMV096n+pAOnqzNOVtM7oAZwfu/lJI94="
+    "version": "0.50.12",
+    "hash": "sha256-08c8h2kA+WCyl/a/0kTlI5xfh2lGXT9vvekcdzmDn0M="
   },
   {
     "pname": "System.IO.Hashing",
-    "version": "10.0.13",
-    "hash": "sha256-UudWV2IQhjERtHAWD7oUcu4q2b1pOPzAOcsH7xdYszQ="
+    "version": "11.0.1",
+    "hash": "sha256-EJGghGkkkd9tieNlBXW3lX5R2sHfg2L7chzmoUdT+zc="
   },
   {
     "pname": "xunit",
@@ -151,7 +151,7 @@
   },
   {
     "pname": "xunit.runner.visualstudio",
-    "version": "4.0.1",
-    "hash": "sha256-c9jZppuLQF9rD6JGr+38OvuHBhWJ+XKyUPpDQP9Gn/U="
+    "version": "4.0.2",
+    "hash": "sha256-/ip5F2+K6n8Jjav3Xvr2nZ/xns8XNnP+iJCN5yn3hGs="
   }
 ]
diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
index 86a2dd92d21f..6c9a19e22fce 100644
--- a/pkgs/by-name/ya/yafc-ce/package.nix
+++ b/pkgs/by-name/ya/yafc-ce/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "yafc-ce";
-  version = "2.21.0";
+  version = "2.22.0";
 
   src = fetchFromGitHub {
     owner = "Yafc-CE";
     repo = "yafc-ce";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y9DlH5Pj8fM2EhZuYzQjCtonKQs74DmU0tiNSXiijmE=";
+    hash = "sha256-AUBjX7AOWpq651cdVdcVXiTzNNWWoGWeYnS7pEO7hH8=";
   };
 
   projectFile = [
