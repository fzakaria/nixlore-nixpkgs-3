From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btcpayserver-altcoins: 2.5.0 -> 2.5.1
Date: Fri, 11 Dec 2026 02:15:27 +0000
Message-ID: <600590.patch.d39df6887cbe@nixpkgs.nixlore.dev>
In-Reply-To: <600590@nixpkgs.nixlore.dev>
References: <600590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600590/commits/d39df6887cbe576dfa85bfdbdf07da4c74c13634
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btcpayserver/deps.json   | 47 +++++++++++-------------
 pkgs/by-name/bt/btcpayserver/package.nix |  4 +-
 2 files changed, 23 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/bt/btcpayserver/deps.json b/pkgs/by-name/bt/btcpayserver/deps.json
index 6cc72a02c8c8..05474037f038 100644
--- a/pkgs/by-name/bt/btcpayserver/deps.json
+++ b/pkgs/by-name/bt/btcpayserver/deps.json
@@ -26,13 +26,13 @@
   },
   {
     "pname": "BTCPayServer.Lightning.All",
-    "version": "1.8.8",
-    "hash": "sha256-LBVuc4LVtftBg6H6UD8pQLhom7uEIaKopoC+hN64e5I="
+    "version": "1.8.9",
+    "hash": "sha256-F9uz/SpCyemCtVpwow2yMaQfwyCE49DWz1zRwNtPfH4="
   },
   {
     "pname": "BTCPayServer.Lightning.CLightning",
-    "version": "1.8.6",
-    "hash": "sha256-yEcLvVZ1U+ZLE9tQf43Q+3OtWuCIHgasGCpXaN58BTw="
+    "version": "1.8.7",
+    "hash": "sha256-+d+NiUc1AtXT5+T1Qv6zwivlX54RusyxAnJss7koivQ="
   },
   {
     "pname": "BTCPayServer.Lightning.Common",
@@ -126,8 +126,8 @@
   },
   {
     "pname": "MailKit",
-    "version": "5.1.0",
-    "hash": "sha256-btgC+cgyji+u5stPZtlOmpxEBmyPyD4zzv5iOkEOEPU="
+    "version": "5.1.1",
+    "hash": "sha256-mu1P7ynyOegEyjG9BaAbqzsht7Vtb+Tr99+sv6MtovQ="
   },
   {
     "pname": "Microsoft.AspNet.SignalR.Client",
@@ -149,21 +149,11 @@
     "version": "10.0.16",
     "hash": "sha256-vIfycx6jYtJR6L56ppmSDIOB8zchPYzsGh+HxdwjWtE="
   },
-  {
-    "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.15",
-    "hash": "sha256-gvhMmUQrOfxYH5mvHkd+hRX/rl2XazOt3Q4c1B5wvPA="
-  },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
     "version": "10.0.16",
     "hash": "sha256-owlG/m90U0CYZpJdQbYc4nSKKGofYTWrbRDYz+msbuU="
   },
-  {
-    "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.15",
-    "hash": "sha256-D8EjcmKLLfq+3R2m4bMeXuENr3WZbJQOlnYot5Q4b1c="
-  },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
     "version": "10.0.16",
@@ -211,8 +201,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
-    "version": "5.12.0",
-    "hash": "sha256-D6W+G7XGmrOEyYIECYtRP+b8qP6DDJbBMYQqdhgJo98="
+    "version": "5.13.0",
+    "hash": "sha256-ghi/q90iGZD7H4O8heOJJ682FWErr0+7XVZxzdATkrQ="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
@@ -221,8 +211,8 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp",
-    "version": "5.12.0",
-    "hash": "sha256-H2hNtP2hcdo7RxvjQT29G7jOK/lSXPmCaqN6Ws0XGuA="
+    "version": "5.13.0",
+    "hash": "sha256-hbrZe0CJfHynmSFpN40tBGdsApht6xutT6DG3t6HQaA="
   },
   {
     "pname": "Microsoft.CodeAnalysis.CSharp.Workspaces",
@@ -421,8 +411,8 @@
   },
   {
     "pname": "MimeKit.Core",
-    "version": "5.1.0",
-    "hash": "sha256-GZDzg2f/NMJawYFiwWP2ismc+mqlNaWpDhEuk/GBsWo="
+    "version": "5.1.1",
+    "hash": "sha256-naWDpY49Om7mokkisqUyOBve78XqO4/qX10buiMjOys="
   },
   {
     "pname": "Mono.TextTemplating",
@@ -434,10 +424,15 @@
     "version": "10.0.24",
     "hash": "sha256-H589BWOjDBUzgbevP1e6Nix1mEHUMlg0StgWJgk6WYk="
   },
+  {
+    "pname": "NBitcoin",
+    "version": "10.0.26",
+    "hash": "sha256-8J3u8p8Yj2O7tc3u5eEE/GKTfXC1ffw7c/RsfNgBmX0="
+  },
   {
     "pname": "NBitcoin.Altcoins",
-    "version": "6.0.14",
-    "hash": "sha256-ASVl9FCxBJbXq6Da7Km156Swrojv+aV5aGDTxtA+pS4="
+    "version": "6.0.16",
+    "hash": "sha256-EHVhNJqN/6p40qEeY8bOHbrI7pVGncCkZO3QDwMlJ60="
   },
   {
     "pname": "NBitpayClient",
@@ -446,8 +441,8 @@
   },
   {
     "pname": "NBXplorer.Client",
-    "version": "5.0.13",
-    "hash": "sha256-v1NQRlWl9G4CxmPUQWGylncQIh6+gi95p51fpQrMv60="
+    "version": "5.0.14",
+    "hash": "sha256-1F7aMX0tmjYNQS+cKXAEBhD4H4/C5O0lthnkocC3HTw="
   },
   {
     "pname": "NETStandard.Library",
diff --git a/pkgs/by-name/bt/btcpayserver/package.nix b/pkgs/by-name/bt/btcpayserver/package.nix
index 52f3d294b954..b87f7b38c610 100644
--- a/pkgs/by-name/bt/btcpayserver/package.nix
+++ b/pkgs/by-name/bt/btcpayserver/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "btcpayserver";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "btcpayserver";
     repo = "btcpayserver";
     tag = "v${version}";
-    hash = "sha256-P9yAliCEhMzm4SXaE+Ob8ra8bs25sbOKolaEkneHgpk=";
+    hash = "sha256-0eARDp5idfZewDJf1MlZPSptF/p/XSxhAF8GhvQc1yo=";
   };
 
   projectFile = "BTCPayServer/BTCPayServer.csproj";
