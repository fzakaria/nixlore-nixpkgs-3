From: "cubewhy" <qby140326@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osu-lazer: 2026.1215.0 -> 2026.1223.1
Date: Thu, 24 Dec 2026 22:31:02 +0000
Message-ID: <607068.patch.08b2a8de0bc2@nixpkgs.nixlore.dev>
In-Reply-To: <607068@nixpkgs.nixlore.dev>
References: <607068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607068/commits/08b2a8de0bc2db23cacb74c482c9580fe18bd3a5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e91b1a3c9b980291f728b7ef1660508c0205d46)
---
 pkgs/by-name/os/osu-lazer/deps.json   | 37 ++++++++++++---------------
 pkgs/by-name/os/osu-lazer/package.nix |  4 +--
 2 files changed, 18 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer/deps.json b/pkgs/by-name/os/osu-lazer/deps.json
index 80811855d419..b1520b30f8ec 100644
--- a/pkgs/by-name/os/osu-lazer/deps.json
+++ b/pkgs/by-name/os/osu-lazer/deps.json
@@ -304,11 +304,6 @@
     "version": "3.0.10",
     "hash": "sha256-Zg0Lthx9LtUZgQCybl5R3qKtSluRdrQdrVlQkRUczKE="
   },
-  {
-    "pname": "JetBrains.Annotations",
-    "version": "2025.2.4",
-    "hash": "sha256-YJpS77UH9tTETCKHr5M+bQOax1BLPFqIr/i+KLN9tEI="
-  },
   {
     "pname": "JetBrains.Annotations",
     "version": "2026.2.0",
@@ -521,23 +516,23 @@
   },
   {
     "pname": "OpenTabletDriver",
-    "version": "0.6.7",
-    "hash": "sha256-W9i/aLaKrtr50p175k7O6JPwggiAheUv07lxEhUnRPE="
+    "version": "0.6.8.1",
+    "hash": "sha256-0YM58FbOoPLRS7QhZDwKD2N6Jtw7OjjOQU+BbL9LgZg="
   },
   {
     "pname": "OpenTabletDriver.Configurations",
-    "version": "0.6.7",
-    "hash": "sha256-rqefS28sg6bM/bqNaLWGXXRM4m1Eh1LvuSHwrxOPVWg="
+    "version": "0.6.8.1",
+    "hash": "sha256-oYU35/o4pCg0FRJw18X13n0pdotmrFyFkAOQlpnXBIQ="
   },
   {
     "pname": "OpenTabletDriver.Native",
-    "version": "0.6.7",
-    "hash": "sha256-iixLrALB1XXzNgfeyU6opLNte5OZQ1jh/huTIyQsRZ8="
+    "version": "0.6.8.1",
+    "hash": "sha256-TWRZxQTdmMQ3xA+jaiMpo5D1W+sfJzsJDPINHv6CgB8="
   },
   {
     "pname": "OpenTabletDriver.Plugin",
-    "version": "0.6.7",
-    "hash": "sha256-0Sb462Etv3b+KtXoxqPW8UAr3/HrWY0lA5gRj9Xrf18="
+    "version": "0.6.8.1",
+    "hash": "sha256-02WJZWfCs5YKizFrUPzcb4bKrFtkISG9RpHLKId+Ecw="
   },
   {
     "pname": "PolySharp",
@@ -556,8 +551,8 @@
   },
   {
     "pname": "ppy.managed-midi",
-    "version": "1.10.2",
-    "hash": "sha256-JqKDea1yCsMIlQGu8OUxw+6J0ZxmHz+VysVzcsZBd4w="
+    "version": "1.10.3",
+    "hash": "sha256-BMjIpJoD8RBDfToaU9DYoZFCJYojquQzngtFItnvk+8="
   },
   {
     "pname": "ppy.ManagedBass",
@@ -581,8 +576,8 @@
   },
   {
     "pname": "ppy.osu.Framework",
-    "version": "2026.1117.0",
-    "hash": "sha256-cDR4v4stghD8Q3g7v+aULDAGcpVk0Eme/mjsP1ISfNk="
+    "version": "2026.1222.0",
+    "hash": "sha256-5Bj7qrWtWMRrJuGWbydN88+smP4Pk2plqiwPOs4/dW8="
   },
   {
     "pname": "ppy.osu.Framework.NativeLibs",
@@ -596,8 +591,8 @@
   },
   {
     "pname": "ppy.osu.Game.Resources",
-    "version": "2026.1112.1",
-    "hash": "sha256-ZCHjUdS+tW+c+1cB4OtYxWGUfcQea2ziUkasXqhLxno="
+    "version": "2026.1222.0",
+    "hash": "sha256-kjubKhanMHOmgxyORsazZo6Apm8/5nqJdR26fKuZf54="
   },
   {
     "pname": "ppy.osuTK.NS20",
@@ -611,8 +606,8 @@
   },
   {
     "pname": "ppy.SDL3-CS",
-    "version": "2026.1002.1",
-    "hash": "sha256-xUUBUf+2q/R52c9tNvMx/1OuP71MYzX0yobm4QSWNWg="
+    "version": "2026.1217.0",
+    "hash": "sha256-iixn/8BX2EH37El8XXPQmh91lSzfDNZGCZzkTm/bW0c="
   },
   {
     "pname": "ppy.Veldrid",
diff --git a/pkgs/by-name/os/osu-lazer/package.nix b/pkgs/by-name/os/osu-lazer/package.nix
index f8658be346fc..1999154e9b73 100644
--- a/pkgs/by-name/os/osu-lazer/package.nix
+++ b/pkgs/by-name/os/osu-lazer/package.nix
@@ -23,13 +23,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "osu-lazer";
-  version = "2026.1215.0";
+  version = "2026.1223.1";
 
   src = fetchFromGitHub {
     owner = "ppy";
     repo = "osu";
     tag = "${finalAttrs.version}-lazer";
-    hash = "sha256-GsNzPsI5+ZgXl+fB2pNPu0wdZ4rvqt71AdhDl6CcZB0=";
+    hash = "sha256-ybTnyVkfo7DsPj9AqK9UhfCyobMzneTe1D7iY6r9Unw=";
   };
 
   projectFile = "osu.Desktop/osu.Desktop.csproj";
