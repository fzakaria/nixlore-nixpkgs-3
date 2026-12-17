From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] github-runner: 2.338.0 -> 2.339.1
Date: Thu, 17 Dec 2026 10:57:46 +0000
Message-ID: <603636.patch.7c9d20328025@nixpkgs.nixlore.dev>
In-Reply-To: <603636@nixpkgs.nixlore.dev>
References: <603636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603636/commits/7c9d20328025aad27150e3e32d41dcfdf13c34e8
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/actions/runner/releases/tag/v2.339.1
---
 pkgs/by-name/gi/github-runner/deps.json   | 103 ++++++++++------------
 pkgs/by-name/gi/github-runner/package.nix |   4 +-
 2 files changed, 51 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/gi/github-runner/deps.json b/pkgs/by-name/gi/github-runner/deps.json
index 7cfb33672a95..1ea79223e01f 100644
--- a/pkgs/by-name/gi/github-runner/deps.json
+++ b/pkgs/by-name/gi/github-runner/deps.json
@@ -11,13 +11,13 @@
   },
   {
     "pname": "Azure.Storage.Blobs",
-    "version": "12.30.0",
-    "hash": "sha256-BHSNl5yzqEy74WQ/gORjvlwRuKurnBbyK/WWDfePVnY="
+    "version": "12.30.2",
+    "hash": "sha256-X3eIQTRACS/vZH2Hg4+DuRbixaBZcnDzyEXm9WuSMtA="
   },
   {
     "pname": "Azure.Storage.Common",
-    "version": "12.29.0",
-    "hash": "sha256-/l8dJ//1lgvpMuTDZVfbEhL6Wk6xqflnB24UX1QGOZ4="
+    "version": "12.29.1",
+    "hash": "sha256-L6BZnVrXps0GxkHSscx1NhxTI7wzJ9AHq3Qt4guOjqo="
   },
   {
     "pname": "Castle.Core",
@@ -31,8 +31,8 @@
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "8.0.25",
-    "hash": "sha256-jECs5Bnog26hhNXElS69wFzMkaVf9D6AwWrH6+qbfqI="
+    "version": "8.0.34",
+    "hash": "sha256-IsM81L7ygVwIYyPqpJkGhJT+UyOFnGT0MZb6It8OFFM="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
@@ -41,28 +41,28 @@
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
-    "version": "10.0.13",
-    "hash": "sha256-Xi7LTJkyH1dABR1VbFjfMYlSmBPJ6tda2kltGsrl+cM="
+    "version": "10.0.16",
+    "hash": "sha256-lAKHXw65+4xKMUsz9p5ARt1HH7FjpoaaWUjl+awR2Xs="
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "17.14.1",
-    "hash": "sha256-f8QytG8GvRoP47rO2KEmnDLxIpyesaq26TFjDdW40Gs="
+    "version": "17.14.2",
+    "hash": "sha256-QeHznLznNyht6ciGc/in7QYpfVcOqwymP+HDc8Kd49w="
   },
   {
     "pname": "Microsoft.DevTunnels.Connections",
-    "version": "1.3.60",
-    "hash": "sha256-OrgGis6JNy+g1FYgTEPvn6JxNpkolCe4DbO5kM1gMfs="
+    "version": "1.3.85",
+    "hash": "sha256-HJKLJckQUQipiGAYEnAWBtkksW0Oaa9RSnlusFxBrmg="
   },
   {
     "pname": "Microsoft.DevTunnels.Contracts",
-    "version": "1.3.60",
-    "hash": "sha256-oIWKhulBptwzYcyibZGtdhuoq7n2C5v6Bu09dIbf+RM="
+    "version": "1.3.85",
+    "hash": "sha256-Dqou3oAHt6oHHoDYSLfFocHIch2kISHIu8+G+rN7YQw="
   },
   {
     "pname": "Microsoft.DevTunnels.Management",
-    "version": "1.3.60",
-    "hash": "sha256-WgSj2vTYuzXr6zZgm8Qo/c/PRXyDB613bdk/58+j8L8="
+    "version": "1.3.85",
+    "hash": "sha256-SLDD+AqtNn+iR1N3IosJDtLNhP6jz3OttXk8otbyOng="
   },
   {
     "pname": "Microsoft.DevTunnels.Ssh",
@@ -146,13 +146,13 @@
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
-    "version": "8.0.25",
-    "hash": "sha256-nNRfKgfqUQTQHTV+rahK/Uo21XiGW1pTs5J6AYg3RrQ="
+    "version": "8.0.34",
+    "hash": "sha256-hkAwZDCZDAG2ZHwJzRF/YOPQpQxU6uCKM06xaCog3vE="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "17.14.1",
-    "hash": "sha256-mZUzDFvFp7x1nKrcnRd0hhbNu5g8EQYt8SKnRgdhT/A="
+    "version": "17.14.2",
+    "hash": "sha256-dpLaTdZsB544kfMtKB3R/utoeEN3X7QBUKZp1Dty8Q0="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -211,13 +211,13 @@
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "17.14.1",
-    "hash": "sha256-QMf6O+w0IT+16Mrzo7wn+N20f3L1/mDhs/qjmEo1rYs="
+    "version": "17.14.2",
+    "hash": "sha256-tGhelcBQVqnAOA1jLaaDb5/w6Ku9Krp2XcWb9bcEnqo="
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "17.14.1",
-    "hash": "sha256-1cxHWcvHRD7orQ3EEEPPxVGEkTpxom1/zoICC9SInJs="
+    "version": "17.14.2",
+    "hash": "sha256-eYOTrqaPo49kq2Elf77Hewa9gkaN2fTTXhweM2DBdjU="
   },
   {
     "pname": "Microsoft.VisualStudio.Validation",
@@ -596,13 +596,8 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "10.0.3",
-    "hash": "sha256-yT3XjTyXEsmn4ptBShNAPUpKIvCEj0H9Gopd5H6MkrQ="
-  },
-  {
-    "pname": "System.Diagnostics.EventLog",
-    "version": "10.0.9",
-    "hash": "sha256-asuR1KqI8IdI83alSGSvPmcfNuPHK5WweZ2uAhuxe2U="
+    "version": "10.0.16",
+    "hash": "sha256-Me99QiKpK6wXWIvH+sR/nbMNMH+Caq4X5bBO6b8mamg="
   },
   {
     "pname": "System.Diagnostics.EventLog",
@@ -626,8 +621,8 @@
   },
   {
     "pname": "System.Formats.Asn1",
-    "version": "10.0.13",
-    "hash": "sha256-eDxUpu+dJZtWZcZJpsw017y/kwXloz44WZPvXy/1aLo="
+    "version": "10.0.16",
+    "hash": "sha256-bJwSrgFPK1OaUF67mNnEyNAm49nHDfXWKlWRzbu71/I="
   },
   {
     "pname": "System.Globalization",
@@ -706,8 +701,8 @@
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "10.0.9",
-    "hash": "sha256-mOoa73lPXvGGA56igef9alNU/nc+nQEOHPJu44dHepc="
+    "version": "10.0.16",
+    "hash": "sha256-jd4rCa/aPY8w8d1QVxCekTfyz1dWOdnJaO4zkaeCN7M="
   },
   {
     "pname": "System.IO.Pipelines",
@@ -926,8 +921,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.13",
-    "hash": "sha256-VO0kV46tNLW1DSWQhCQ0MvEXM+J1S4sZbnmdNBjTBKc="
+    "version": "10.0.16",
+    "hash": "sha256-FYReWMF2Zkjblj3RMLAjAmiH5bqiFLx731HSjjLzkwU="
   },
   {
     "pname": "System.Security.Cryptography.Primitives",
@@ -936,8 +931,8 @@
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.13",
-    "hash": "sha256-sLRKzotd7MEpuW3MYoHH6iOJdd0YST9SXw3SoE2pjW0="
+    "version": "10.0.16",
+    "hash": "sha256-Ix+sstAoLkyJKMX0KoTLF7+lu7T0F2mMkQjXYR+yYRA="
   },
   {
     "pname": "System.Security.Cryptography.X509Certificates",
@@ -961,13 +956,8 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "10.0.3",
-    "hash": "sha256-3QQOhe001OZv58OeH51TfQ2Kch9T0SnhjyKSRioGj84="
-  },
-  {
-    "pname": "System.ServiceProcess.ServiceController",
-    "version": "10.0.9",
-    "hash": "sha256-Z3M1YYCnY2dThtLcG7661EEXL3GgN3Ea5L2SXpnp32w="
+    "version": "10.0.16",
+    "hash": "sha256-2MTfe7g6CA59cJkQ6gGjsL8KkQVMFGCOqoy1ETlJRRE="
   },
   {
     "pname": "System.Text.Encoding",
@@ -981,8 +971,8 @@
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "10.0.12",
-    "hash": "sha256-EGamtv/G2JGE7IOXiXHalYaXHVR6r8eYv5RRz2Y4nuA="
+    "version": "10.0.16",
+    "hash": "sha256-/lR2cZDWmkshcxDz4naAQGst0gLQ82HXVpOGYO4roCw="
   },
   {
     "pname": "System.Text.Encoding.Extensions",
@@ -994,6 +984,11 @@
     "version": "4.3.0",
     "hash": "sha256-vufHXg8QAKxHlujPHHcrtGwAqFmsCD6HKjfDAiHyAYc="
   },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "10.0.16",
+    "hash": "sha256-/kKrWT3VapfMyiG52c99NyOH/8qx63kCItg8qV9ipVM="
+  },
   {
     "pname": "System.Text.Encodings.Web",
     "version": "10.0.9",
@@ -1001,8 +996,8 @@
   },
   {
     "pname": "System.Text.Json",
-    "version": "10.0.9",
-    "hash": "sha256-7LNfBJ5Q/yxOuFa6d0mEIBNJEfO/UN5J13qbIFIo/5A="
+    "version": "10.0.16",
+    "hash": "sha256-AX38ZI+yrNTT0OnmUKQ3Jf2+3yzTzvnOB9pCRqnu5e0="
   },
   {
     "pname": "System.Text.RegularExpressions",
@@ -1021,8 +1016,8 @@
   },
   {
     "pname": "System.Threading.Channels",
-    "version": "10.0.10",
-    "hash": "sha256-HCTjxLnKxalcdPZatq5/x1YZPcLExAR9cC8h4c2Ar3s="
+    "version": "10.0.16",
+    "hash": "sha256-008V56/QOOMjB6+CYv31e6QPtQOkVKnxepP90AP2G+k="
   },
   {
     "pname": "System.Threading.Tasks",
@@ -1101,8 +1096,8 @@
   },
   {
     "pname": "xunit.runner.visualstudio",
-    "version": "4.0.0",
-    "hash": "sha256-1CY2ZY7UEnMdeTFXW4dX4xHD1mB4VWuU1Rsa8ROHcQE="
+    "version": "4.0.2",
+    "hash": "sha256-/ip5F2+K6n8Jjav3Xvr2nZ/xns8XNnP+iJCN5yn3hGs="
   },
   {
     "pname": "YamlDotNet.Signed",
diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 9a67af77902c..7d4cad71f997 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -33,13 +33,13 @@ assert builtins.all (
 
 buildDotnetModule (finalAttrs: {
   pname = "github-runner";
-  version = "2.338.2";
+  version = "2.339.1";
 
   src = fetchFromGitHub {
     owner = "actions";
     repo = "runner";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rs6sNQ7h4EARlnGlSg6UcEO5HXMTdcSpv6SaY1KPOB4=";
+    hash = "sha256-3PG+rNz7YefXhp/O8AJDP2UOdRJ2RxPBBOidb56qXaA=";
     leaveDotGit = true;
     postFetch = ''
       git -C $out rev-parse HEAD > $out/.git-revision
