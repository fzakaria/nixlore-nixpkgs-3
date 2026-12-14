From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.25.72 -> 0.25.143
Date: Mon, 14 Dec 2026 12:35:47 +0000
Message-ID: <602305.patch.2281c885448f@nixpkgs.nixlore.dev>
In-Reply-To: <602305@nixpkgs.nixlore.dev>
References: <602305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602305/commits/2281c885448f9b4c366bcda6c211952f3d40bd5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66fb91134bbdfd9e57ab06f51563d2387fbac846)
---
 pkgs/by-name/ja/jackett/deps.json   | 132 ++++++++++++++--------------
 pkgs/by-name/ja/jackett/package.nix |   4 +-
 2 files changed, 68 insertions(+), 68 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/deps.json b/pkgs/by-name/ja/jackett/deps.json
index 8af41005ad63..9ee5aa31ac75 100644
--- a/pkgs/by-name/ja/jackett/deps.json
+++ b/pkgs/by-name/ja/jackett/deps.json
@@ -1,18 +1,18 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.10.2",
-    "hash": "sha256-WuSAM2pNSxP8uPrQUnsL8dZtGm0qtkTQageI+X9+9ds="
+    "version": "1.11.0",
+    "hash": "sha256-SOFaHl4oxbP3AHE1xH4hgXvmHGbGoMKs7W8HRaFTMC0="
   },
   {
     "pname": "AngleSharp",
-    "version": "1.9.0",
-    "hash": "sha256-bDr9bJ692FpP3oEbqPgc2whl6KqjT0l/GMwyCOUTyvg="
+    "version": "1.11.1",
+    "hash": "sha256-QQa/iv0YTQXRBHJ/pAgmTmSDBFl1vcN0F3vU/G7NpA8="
   },
   {
     "pname": "AngleSharp.Xml",
-    "version": "1.3.0",
-    "hash": "sha256-qZhU89DwZNloU354IFQXWm6OWSbm+GdIwZMMy5HQ4Ck="
+    "version": "1.4.0",
+    "hash": "sha256-2iLOzdt8ePTZ7iQZrMqgZoD7U1O2zBOLQzsQ9Zie7A4="
   },
   {
     "pname": "Autofac",
@@ -61,58 +61,58 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
-    "version": "10.0.15",
-    "hash": "sha256-ov2FsLKlvT5hmAxduWU1fkFla38NF7xIAczeYet5XnU="
+    "version": "10.0.16",
+    "hash": "sha256-Wsa78BvqosYMFdhycPDzjfyLp9LIY9VjuiQnTS93eog="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection",
-    "version": "10.0.15",
-    "hash": "sha256-3nWQGNcejFnmR23YiwVU1XcjOfpI70EDGAkaWyZB2YA="
+    "version": "10.0.16",
+    "hash": "sha256-gyHfylEF/W1X0wqds7I6u5dGgccGdmcsqYX0+LLZXWk="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-cwmpwb1+PgJQOthe8l7Shd14j0MFvUo7QdwVUkuIZIc="
+    "version": "10.0.16",
+    "hash": "sha256-4l1usWmWch7MLgSvIIaUsDTyBNfzeFZ+8i/ArdruMec="
   },
   {
     "pname": "Microsoft.AspNetCore.Http",
-    "version": "2.3.14",
-    "hash": "sha256-7q5tJrQAAFOayaWLvLeTVyzskwBAg0wy9BBBxJpOmv4="
+    "version": "2.3.15",
+    "hash": "sha256-z7x4n1r+t6/B7i99Z75t3NHTp9yRSMgDtplU2GFEwjY="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Abstractions",
-    "version": "2.3.13",
-    "hash": "sha256-pB5cs0GZoU8rxOFdSKYcrlwWaWmCVI8Ej3tpBs6PQvM="
+    "version": "2.3.14",
+    "hash": "sha256-vbFdB1xDPhPqePqQYI+igJlCRsuaZAd4cJNToduHMwc="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Features",
-    "version": "2.3.12",
-    "hash": "sha256-N5ccY0FCdFnbtwfuj+rFt/LUS+1D/uZ8edUvEvrXwpI="
+    "version": "2.3.13",
+    "hash": "sha256-uNYch/DYZ4OIkH45e+TLBIKhq90vZQiUc18v98yIUp0="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "10.0.15",
-    "hash": "sha256-gvhMmUQrOfxYH5mvHkd+hRX/rl2XazOt3Q4c1B5wvPA="
+    "version": "10.0.16",
+    "hash": "sha256-owlG/m90U0CYZpJdQbYc4nSKKGofYTWrbRDYz+msbuU="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "10.0.15",
-    "hash": "sha256-D8EjcmKLLfq+3R2m4bMeXuENr3WZbJQOlnYot5Q4b1c="
+    "version": "10.0.16",
+    "hash": "sha256-+lI1As74uTJwJuZmDLQeY0NWcOcPb0C0ChUPZwvizAw="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "2.3.13",
-    "hash": "sha256-pATeIF5YFKEJt8VFQ42U2NHPnFi8MVpQoAxGqfnvHtk="
+    "version": "2.3.14",
+    "hash": "sha256-r2N0jQeSaLH5cBHx1lp+a5wH3lZuSQTBtgS7Q4xQzVk="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "2.3.14",
-    "hash": "sha256-r2N0jQeSaLH5cBHx1lp+a5wH3lZuSQTBtgS7Q4xQzVk="
+    "version": "2.3.15",
+    "hash": "sha256-CuqjstFphaNrj7uML6EcLAo89ywfS6F5ckVPJca7FbU="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "10.0.15",
-    "hash": "sha256-kUUVWr150TjF2oQw+QLHkXP5qJahVKOF+YYLhldO0Rk="
+    "version": "10.0.16",
+    "hash": "sha256-vebpddqJ2X26o9BJIZtjwvZMViWrkfsg89+vm8/3X/g="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
@@ -146,8 +146,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-641Ah2yscfzSE+Um6rGbxPKuRq5rdVI7N3bns4c6Rq4="
+    "version": "10.0.16",
+    "hash": "sha256-X/6Gw3Ptors1yPczlzWQWPY4IA9vh03AgtNdysqpi10="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
@@ -161,8 +161,8 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-AZITXEyM9A9ih8ZOSC4NDA5e4ok64WJOefkcA057BuI="
+    "version": "10.0.16",
+    "hash": "sha256-IdrVCcOq3GhfvCWCwAJc1HuOiqw+IimMQntqiOhxO5o="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
@@ -171,18 +171,18 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-vzVIGRfekcbSGX1+m+SlMb7QjjvcWiwYA9EDD5tetg4="
+    "version": "10.0.16",
+    "hash": "sha256-62XKCdjxzW17VFRRegelmdaoXWQN1B4WM95kR/m8wUI="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-Vpe5Zqt2d1/+ipiIXxs43rTUYBpn3kItN4hatEG5jBo="
+    "version": "10.0.16",
+    "hash": "sha256-Bvaizs8mMrS4SiVAHo7aGv09y6AHFbDosPQ2C6XsqnE="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-VNV2rFFa3ia0hm9tNf6P6RZ2X+L2/W5gfLJHuGW1Zbw="
+    "version": "10.0.16",
+    "hash": "sha256-+D1hAZA9dGkMvKAm4QgmB2wT9ldiPV4+tnm4ttv72+8="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -191,8 +191,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-5PiX8pTq8xgnb25dFvvVufxUZdmwiAB0Fr7vlAYvCYs="
+    "version": "10.0.16",
+    "hash": "sha256-lyPsmBWMQr2t7QyEn9NUnoqtSDM+wAHEaw0TP4sG9OQ="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
@@ -206,8 +206,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Options",
-    "version": "10.0.15",
-    "hash": "sha256-8Jh+A5CVAEALbpFtrv7Fse/pNKJuxr9fBgqRjVa0+mM="
+    "version": "10.0.16",
+    "hash": "sha256-T5DQhXncd5HaOVz6WUOCPU+PjgMRUCUODtWiqNGZhoA="
   },
   {
     "pname": "Microsoft.Extensions.Options",
@@ -221,8 +221,8 @@
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
-    "version": "10.0.15",
-    "hash": "sha256-W+EzkWgBumLOA93pNnt6iOC+v5n4RLWY/SK09vNg9sU="
+    "version": "10.0.16",
+    "hash": "sha256-lAwjv417J6mbvLKy3QfeT5ORTiTPoElMi/uSE1CRP/Q="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
@@ -231,8 +231,8 @@
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
-    "version": "2.3.13",
-    "hash": "sha256-0mq/K+DvkYZUrtDzgZ/vCyCXWkjFu+SxjPUk9aVAGAw="
+    "version": "2.3.14",
+    "hash": "sha256-cTNr7fwmjW+I/05SLmBtjmn5mA4rZxBrGVIhqWo9h8E="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
@@ -446,8 +446,8 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "10.0.15",
-    "hash": "sha256-hmUKTk6TacUjylZw/va6drSn8lzJr+gpH85Q5KIqBlE="
+    "version": "10.0.16",
+    "hash": "sha256-Me99QiKpK6wXWIvH+sR/nbMNMH+Caq4X5bBO6b8mamg="
   },
   {
     "pname": "System.Drawing.Common",
@@ -461,8 +461,8 @@
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "10.0.15",
-    "hash": "sha256-VwGKGiZ7yJCR35v1DmNMEk+PQbIXqiOv5nYX1RL/GDY="
+    "version": "10.0.16",
+    "hash": "sha256-jd4rCa/aPY8w8d1QVxCekTfyz1dWOdnJaO4zkaeCN7M="
   },
   {
     "pname": "System.IO.Pipelines",
@@ -526,13 +526,13 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "10.0.15",
-    "hash": "sha256-ctNJYS2jnSHuLuRd+89Fx9gJCMz6vVtk2lumHHG0amA="
+    "version": "10.0.16",
+    "hash": "sha256-FYReWMF2Zkjblj3RMLAjAmiH5bqiFLx731HSjjLzkwU="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "10.0.15",
-    "hash": "sha256-Kh309OpAo7K6pV0RCJIxU2Bdi4ZSg11UhVr5GT3FvXQ="
+    "version": "10.0.16",
+    "hash": "sha256-Ix+sstAoLkyJKMX0KoTLF7+lu7T0F2mMkQjXYR+yYRA="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
@@ -541,8 +541,8 @@
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "10.0.15",
-    "hash": "sha256-/YLg7i3lO4poP0WDjUtlQ4Ghg8FhDmCHu/JLz6XW7H4="
+    "version": "10.0.16",
+    "hash": "sha256-I6jQV++qgUUrI2SqIJ1yB8c/NobkA9c1jx8JTR7R33k="
   },
   {
     "pname": "System.Security.Permissions",
@@ -556,18 +556,18 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "10.0.15",
-    "hash": "sha256-Jde8zRFHwc0JCaLux9oNsNaDlT0XMHA8xR2pukQAr74="
+    "version": "10.0.16",
+    "hash": "sha256-2MTfe7g6CA59cJkQ6gGjsL8KkQVMFGCOqoy1ETlJRRE="
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "10.0.15",
-    "hash": "sha256-T7LDcoq0XcjCdZzxDXE8ALF304j7d8YhAqQXEUREv0I="
+    "version": "10.0.16",
+    "hash": "sha256-/lR2cZDWmkshcxDz4naAQGst0gLQ82HXVpOGYO4roCw="
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "10.0.15",
-    "hash": "sha256-U2oDwUCJwX4MUt0+m2fHz5PQxfc7JTANpKQjyPm3+4k="
+    "version": "10.0.16",
+    "hash": "sha256-/kKrWT3VapfMyiG52c99NyOH/8qx63kCItg8qV9ipVM="
   },
   {
     "pname": "System.Text.Encodings.Web",
@@ -576,8 +576,8 @@
   },
   {
     "pname": "System.Text.Json",
-    "version": "10.0.15",
-    "hash": "sha256-b/CdZmWEFxjtE9aQdPbMRHC1TUlRcx3OtAkfJRjviJA="
+    "version": "10.0.16",
+    "hash": "sha256-AX38ZI+yrNTT0OnmUKQ3Jf2+3yzTzvnOB9pCRqnu5e0="
   },
   {
     "pname": "System.Threading.Tasks.Extensions",
@@ -601,7 +601,7 @@
   },
   {
     "pname": "YamlDotNet",
-    "version": "18.1.0",
-    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
+    "version": "18.1.1",
+    "hash": "sha256-3FK+akojVJd2BmFX3X7ZJqmFp5MlcUtt/QVHRSZcROo="
   }
 ]
diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index 49c82d77036c..19be2c5046a3 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,13 +12,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.25.72";
+  version = "0.25.143";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lx06HRbZqpGqM1F/8TyHKAb5RBkYZ3CNYrG+N0Y3cIE=";
+    hash = "sha256-661A28XeiFI8/myyQ/rb5+CWI8m2moI9oBkj7naesCM=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
