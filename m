From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prowlarr: 3.1.0.5799 -> 3.2.1.5871
Date: Thu, 24 Dec 2026 14:44:39 +0000
Message-ID: <606941.patch.b9d2f6fba823@nixpkgs.nixlore.dev>
In-Reply-To: <606941@nixpkgs.nixlore.dev>
References: <606941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606941/commits/b9d2f6fba823f111093d1a8fa93cbf9bc001bb07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a95385bedbbf483bbdfdc7cd54ca288ca139362c)
---
 pkgs/by-name/pr/prowlarr/deps.json   | 180 +++++++++++++--------------
 pkgs/by-name/pr/prowlarr/package.nix |   7 +-
 2 files changed, 92 insertions(+), 95 deletions(-)

diff --git a/pkgs/by-name/pr/prowlarr/deps.json b/pkgs/by-name/pr/prowlarr/deps.json
index d091cf84d401..5a76db5ce3ae 100644
--- a/pkgs/by-name/pr/prowlarr/deps.json
+++ b/pkgs/by-name/pr/prowlarr/deps.json
@@ -1,18 +1,18 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.10.5",
-    "hash": "sha256-lMBipLq1tnfiKTfTOJwWG/JOHei2EiTKPhit+Ni4whs="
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
-    "version": "1.3.1",
-    "hash": "sha256-SQjI/DtyY7+6RMWbiNrrrw88HDI84OlYuEpWpKyb9LM="
+    "version": "1.4.0",
+    "hash": "sha256-2iLOzdt8ePTZ7iQZrMqgZoD7U1O2zBOLQzsQ9Zie7A4="
   },
   {
     "pname": "BouncyCastle.Cryptography",
@@ -121,33 +121,33 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
-    "version": "10.0.15",
-    "hash": "sha256-ov2FsLKlvT5hmAxduWU1fkFla38NF7xIAczeYet5XnU="
+    "version": "10.0.16",
+    "hash": "sha256-Wsa78BvqosYMFdhycPDzjfyLp9LIY9VjuiQnTS93eog="
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.KeyDerivation",
-    "version": "10.0.15",
-    "hash": "sha256-9SBOAjkaQqYAONGLGZ53340p1MK8+a9nLstIrpPKcRo="
+    "version": "10.0.16",
+    "hash": "sha256-a/q8xYE3SoWGHISE4FQaXDBDUhUyECy1DW6okkt/bFo="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "10.0.15",
-    "hash": "sha256-CGgPE+GY9u/oFNlihc0Z7h+wb7aH1dBbBqS0pK9k4ys="
+    "version": "10.0.16",
+    "hash": "sha256-B+zJ7uXsYr3lpOCZXPVVmddRnsJyTbhF6A/aFQgv/HQ="
   },
   {
     "pname": "Microsoft.CodeCoverage",
-    "version": "18.11.1",
-    "hash": "sha256-FtaSJkL/Mxh04f991S/xgL2wxlWL5QWZOGDcoFcKdvI="
+    "version": "18.13.0",
+    "hash": "sha256-EhuOhvKsGuRUMmmy/BOQ7fApFrhCZP7XPxdoI5VJLA0="
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
-    "version": "10.0.15",
-    "hash": "sha256-M2WUAYW8Zesq1CZvBGoeBZKQ9XtFB/oLVEQqzCa0kTY="
+    "version": "10.0.16",
+    "hash": "sha256-NT+hXOzF4BVvwBczUZSnR99NMPISOycLqCCbL18GvkE="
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
@@ -156,38 +156,38 @@
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Binder",
-    "version": "10.0.15",
-    "hash": "sha256-9AAXY881gvlRNGFBiddppVceQekY03k3hzZEgs/hXV4="
+    "version": "10.0.16",
+    "hash": "sha256-tDC4nKHIReIltQkKilGpHcl/9I9QpbaWXCR/6ebsBj8="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.CommandLine",
-    "version": "10.0.15",
-    "hash": "sha256-ss72UwGapbz8xZhPk8xr0+AyT3HxcmqMu/iPhOk5xoU="
+    "version": "10.0.16",
+    "hash": "sha256-bGW2f2H3b+s7QVTfLfUdmt+ExQVIUI8X3YZ2Q+3+VFU="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.EnvironmentVariables",
-    "version": "10.0.15",
-    "hash": "sha256-0mNvwcH0gmuHyT3zqK62V/2xhvzcOn/i99ixC1qQkQ0="
+    "version": "10.0.16",
+    "hash": "sha256-CO5QdwZ4H+0yu3UIbMOtp4v4YwNaxJb8tNaXpZvLzmU="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.FileExtensions",
-    "version": "10.0.15",
-    "hash": "sha256-yfZTqMRNMRmMdqOg9W/PxKlODhr0NheKqpPU871rXcQ="
+    "version": "10.0.16",
+    "hash": "sha256-MoKMwUsxvbV2qKEK7KXh8xIbPFN5gxfHbJ5145gTkik="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Json",
-    "version": "10.0.15",
-    "hash": "sha256-A3PiRbtZqMADXFX/hvC+INVRnbtQHmrQouLWazmpxj8="
+    "version": "10.0.16",
+    "hash": "sha256-4p0vqM/zEPP7GaeA1zxjBT2StGj/nXH6v3h2/GptWTs="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.UserSecrets",
-    "version": "10.0.15",
-    "hash": "sha256-KbU8xVb+BvZ1miJpxLfrLIteCONkzA9ia1r7yfQN9c8="
+    "version": "10.0.16",
+    "hash": "sha256-Ncm7pjV6fqutlZ9nxnVbFvPks1ZitS4e26TKTv+PyPA="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
-    "version": "10.0.15",
-    "hash": "sha256-2rEiL9H3hUhp7QxzAvhUVsMzNwEVIjq4IksvXSv7Yhg="
+    "version": "10.0.16",
+    "hash": "sha256-aLt0OZm1GoEz40cd3Sa282IUewf1IxFKN+/157NImPc="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
@@ -201,8 +201,8 @@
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
@@ -221,48 +221,48 @@
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics",
-    "version": "10.0.15",
-    "hash": "sha256-TOTvZ8AxwC9JISgDqnDnl4dBZ7hiCSUR7pEAVFd5mxE="
+    "version": "10.0.16",
+    "hash": "sha256-aZYZv7vIkpU4ri0rpfXGPdR2MA3D6kn8r6RfGHGrii8="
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
     "pname": "Microsoft.Extensions.FileProviders.Physical",
-    "version": "10.0.15",
-    "hash": "sha256-wJxPEc1nfphFxfNEg4nzH4i0zMqwLHTF9UQ7hezEREE="
+    "version": "10.0.16",
+    "hash": "sha256-q4oav86+v5Vn6kNOs4ahB98xSEZ1+tU1ES7f8CJW2LM="
   },
   {
     "pname": "Microsoft.Extensions.FileSystemGlobbing",
-    "version": "10.0.15",
-    "hash": "sha256-ddnpDCDOyLzB8w5TilQXgzQ5KTcZnjWoMMmFSwdtz+M="
+    "version": "10.0.16",
+    "hash": "sha256-vKdm30bXtpVKXvc8WqT5ttXVS1qFjVRMBHcQlT728uE="
   },
   {
     "pname": "Microsoft.Extensions.Hosting",
-    "version": "10.0.15",
-    "hash": "sha256-ZqwUxQXmEvN2ov5fz+yZJYi2pMHOgsZKQn/iSqRHUCw="
+    "version": "10.0.16",
+    "hash": "sha256-hkYD9GgSaJ+E1WX/2JcsXgmwSnNCTZzDrTquYECXJCs="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "10.0.15",
-    "hash": "sha256-VNV2rFFa3ia0hm9tNf6P6RZ2X+L2/W5gfLJHuGW1Zbw="
+    "version": "10.0.16",
+    "hash": "sha256-+D1hAZA9dGkMvKAm4QgmB2wT9ldiPV4+tnm4ttv72+8="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.WindowsServices",
-    "version": "10.0.15",
-    "hash": "sha256-MyobZTldtoMuHoq+ALKP8wmZki6rmBHc6pgEc74OGW4="
+    "version": "10.0.16",
+    "hash": "sha256-G0nBFeuDOYHLCbwgZK2KTFKAYl89L3FF1w8wkZw5wGU="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
-    "version": "10.0.15",
-    "hash": "sha256-NSSLSqMBermOw7x+9jq0Apx+ogj9WDPcfW7AG3jwfwQ="
+    "version": "10.0.16",
+    "hash": "sha256-TLZD9AiFcgkVY/sxp474oxYIEtvuA9sjShztsp+BmU4="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -276,8 +276,8 @@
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
@@ -286,33 +286,33 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Configuration",
-    "version": "10.0.15",
-    "hash": "sha256-WBPDcWb0LBYbK0Fv1LGRxObna/JC5QYMW3AFcUidIV0="
+    "version": "10.0.16",
+    "hash": "sha256-XvSBgs/E1ylv28N+qPoKOvBjv1p2M2Tp5EYjixAKd6Q="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Console",
-    "version": "10.0.15",
-    "hash": "sha256-WktMpzA4YVsIR1C5maaby7au+aG1muGuRfJcz2mRZZM="
+    "version": "10.0.16",
+    "hash": "sha256-iGUHnwJDiflZgog6lNHjFB6XPG2K6OwjPvmIn9jfk20="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Debug",
-    "version": "10.0.15",
-    "hash": "sha256-0J1uu+3vPv+rZGib88w0+oGugngdphRQjX15FOK0PpI="
+    "version": "10.0.16",
+    "hash": "sha256-6WAzMPNAChTKj6x5FKP1MnhubDTyVLSlD5vkJaKv3ZU="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventLog",
-    "version": "10.0.15",
-    "hash": "sha256-xvlhQd0W2ZgZdPRvvp5U98A11CLYpZ7i72k6Wr5oXuI="
+    "version": "10.0.16",
+    "hash": "sha256-bxOn67rXqgLsWYZzQfjqALN47p+VmOMJ7z6hmNkAOdA="
   },
   {
     "pname": "Microsoft.Extensions.Logging.EventSource",
-    "version": "10.0.15",
-    "hash": "sha256-lhRmVOh/MeDyNu9WKu4+B1lS2+T8hsMQAQHmKQbc13c="
+    "version": "10.0.16",
+    "hash": "sha256-+H5dU0rFEGiMR+f2N7aSU7UFBlUfj2j/4QaXNhfrHM0="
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
@@ -321,13 +321,13 @@
   },
   {
     "pname": "Microsoft.Extensions.Options.ConfigurationExtensions",
-    "version": "10.0.15",
-    "hash": "sha256-EZmK7c5qcqiW8t2zIi8XNFhXKq4ef+4UOoZ7k6q5L/A="
+    "version": "10.0.16",
+    "hash": "sha256-F5zgjg4XSczmwgbFIg5mcqFcRPE/+DzogKFrfriFoIA="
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
@@ -336,13 +336,13 @@
   },
   {
     "pname": "Microsoft.Net.Http.Headers",
-    "version": "10.0.15",
-    "hash": "sha256-SjcPgVLL/3ff1UrUGUD1MCwhoMeAyDmXWchV0AcR4QM="
+    "version": "10.0.16",
+    "hash": "sha256-i/Ma+PHbxehxl15kBMdHaFB/E0A50rh0Kyc3BhtR/zg="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
-    "version": "18.11.1",
-    "hash": "sha256-/6mmdlzSZRA6Akt+sT5CKwB+Ds1oeQ2zUvCRmu2eVnY="
+    "version": "18.13.0",
+    "hash": "sha256-fSDsPWbFCSgoDymlHlie4277iK0U5s6oIJMfNEUW17g="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -386,8 +386,8 @@
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
-    "version": "18.11.1",
-    "hash": "sha256-pc62L6e88PEhoJLWTSwa3tVHZ/JefDL4gDzf7FzjTSo="
+    "version": "18.13.0",
+    "hash": "sha256-y8HU1978VOSSNpyrW5TFYrn+uQ+Ijk0UWZYEl6I7vBU="
   },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
@@ -396,8 +396,8 @@
   },
   {
     "pname": "Microsoft.TestPlatform.TestHost",
-    "version": "18.11.1",
-    "hash": "sha256-F1WDed6YvffV+nnYyZ8WqIJ6mx94H9ujh5MFve5ROaw="
+    "version": "18.13.0",
+    "hash": "sha256-noEIjcxlGGAoHT8BPRm6P8s1Ek8TRfWxpfKnEpTUas4="
   },
   {
     "pname": "Microsoft.Win32.SystemEvents",
@@ -541,8 +541,8 @@
   },
   {
     "pname": "SourceGear.sqlite3",
-    "version": "3.53.4",
-    "hash": "sha256-PrKw/AkB++CbeDloscGwAurHh4BT/kfTCed9ImgBDZo="
+    "version": "3.55.0",
+    "hash": "sha256-oHZGQ40lHgyoUwRiUYuwmhU6dbWnZgArF0PKRpIq2nc="
   },
   {
     "pname": "Swashbuckle.AspNetCore.Swagger",
@@ -566,13 +566,13 @@
   },
   {
     "pname": "System.Data.SQLite",
-    "version": "2.0.4",
-    "hash": "sha256-XVqprPA1mcDt/OJd6bTRCzxAofLVUfSpHd28zOWKL1k="
+    "version": "2.0.5",
+    "hash": "sha256-nUqlFJqA0hX8LRvt+nk25ar/luy51VJw2cTWEJsNfJA="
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
@@ -591,8 +591,8 @@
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
@@ -606,8 +606,8 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "10.0.15",
-    "hash": "sha256-Jde8zRFHwc0JCaLux9oNsNaDlT0XMHA8xR2pukQAr74="
+    "version": "10.0.16",
+    "hash": "sha256-2MTfe7g6CA59cJkQ6gGjsL8KkQVMFGCOqoy1ETlJRRE="
   },
   {
     "pname": "System.ValueTuple",
@@ -626,7 +626,7 @@
   },
   {
     "pname": "YamlDotNet",
-    "version": "18.1.0",
-    "hash": "sha256-Wf/mWt5nrZ2IYmf4d7Y0pFA2PLgblOGducpMNkYUFvY="
+    "version": "18.1.1",
+    "hash": "sha256-3FK+akojVJd2BmFX3X7ZJqmFp5MlcUtt/QVHRSZcROo="
   }
 ]
diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index d4ac2dde16d2..25b5abeb4708 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -16,11 +16,10 @@
   python3Packages,
   nix,
   prefetch-yarn-deps,
-  fetchpatch,
   applyPatches,
 }:
 let
-  version = "3.1.0.5799";
+  version = "3.2.1.5871";
   # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
   # the already patched lockfile to `fetchYarnDeps`.
   src = applyPatches {
@@ -28,12 +27,10 @@ let
       owner = "Prowlarr";
       repo = "Prowlarr";
       tag = "v${version}";
-      hash = "sha256-9QXMbLf9gF+01oZnBWqc3GKxIETNUsnfJtisYjQfEV0=";
+      hash = "sha256-uMFP6GeOxhUnMgJ13t3AfNSEgiJMnfFcKxwUQWp5Rso=";
     };
     postPatch = ''
       mv src/NuGet.config NuGet.Config
-      substituteInPlace global.json \
-        --replace-fail '10.0.404' '10.0.403'
     '';
   };
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.hostPlatform.system;
