From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roslyn-ls: 5.14.0-1.26561.8 -> 5.15.0-1.26609.1
Date: Fri, 18 Dec 2026 19:06:49 +0000
Message-ID: <604355.patch.73583091c8f2@nixpkgs.nixlore.dev>
In-Reply-To: <604355@nixpkgs.nixlore.dev>
References: <604355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604355/commits/73583091c8f2d1c237a19240e2249511d9ffe791
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roslyn-ls/deps.json   | 54 +++++++++++++++------------
 pkgs/by-name/ro/roslyn-ls/package.nix |  6 +--
 2 files changed, 33 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ro/roslyn-ls/deps.json b/pkgs/by-name/ro/roslyn-ls/deps.json
index 35f223293a37..c09d3e8ca24b 100644
--- a/pkgs/by-name/ro/roslyn-ls/deps.json
+++ b/pkgs/by-name/ro/roslyn-ls/deps.json
@@ -91,9 +91,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.BannedApiAnalyzers",
-    "version": "5.13.0-1.26516.4",
-    "hash": "sha256-lJq5vk3Fjvh5P05U578grss0na26rdSMqfV+Yw5can0=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.13.0-1.26516.4/microsoft.codeanalysis.bannedapianalyzers.5.13.0-1.26516.4.nupkg"
+    "version": "5.14.0-1.26565.1",
+    "hash": "sha256-xj8Ax8H915VYW7J/226MEer33T/ISAqWt7gthewhA/0=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.bannedapianalyzers/5.14.0-1.26565.1/microsoft.codeanalysis.bannedapianalyzers.5.14.0-1.26565.1.nupkg"
   },
   {
     "pname": "Microsoft.CodeAnalysis.Common",
@@ -115,9 +115,9 @@
   },
   {
     "pname": "Microsoft.CodeAnalysis.PublicApiAnalyzers",
-    "version": "5.13.0-1.26516.4",
-    "hash": "sha256-Y293HrtKiYSShui7R10akVTBXayQ+TzwwvneLgiRESE=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.13.0-1.26516.4/microsoft.codeanalysis.publicapianalyzers.5.13.0-1.26516.4.nupkg"
+    "version": "5.14.0-1.26565.1",
+    "hash": "sha256-7OpfM6NlZzCymiGQB/UAo7LfOzmcM5KYLNFXZjeMr/U=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.codeanalysis.publicapianalyzers/5.14.0-1.26565.1/microsoft.codeanalysis.publicapianalyzers.5.14.0-1.26565.1.nupkg"
   },
   {
     "pname": "Microsoft.CSharp",
@@ -127,27 +127,27 @@
   },
   {
     "pname": "Microsoft.DiaSymReader",
-    "version": "2.2.10",
-    "hash": "sha256-ddMkW7sG5FpEUSDbhw1R+d4SPb6P5UIsIoi5tdPzbP4=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/microsoft.diasymreader/2.2.10/microsoft.diasymreader.2.2.10.nupkg"
+    "version": "12.0.0-alpha.1.26564.104",
+    "hash": "sha256-wMXq/shwulIOfj7Ha/tmnBU4+DrbdlqEgXcQnT77tGk=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/microsoft.diasymreader/12.0.0-alpha.1.26564.104/microsoft.diasymreader.12.0.0-alpha.1.26564.104.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.Arcade.Sdk",
-    "version": "11.0.0-beta.26560.10",
-    "hash": "sha256-w6cAfJDJfCUkyCm75KYMl9UhMWiRGBEw5wPzA6WJQFc=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/11.0.0-beta.26560.10/microsoft.dotnet.arcade.sdk.11.0.0-beta.26560.10.nupkg"
+    "version": "11.0.0-beta.26607.5",
+    "hash": "sha256-7vbjspuYdaTVDslrpJSGQczzGinqjOc//ceZpMIkFTs=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.arcade.sdk/11.0.0-beta.26607.5/microsoft.dotnet.arcade.sdk.11.0.0-beta.26607.5.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.Helix.JobMonitor",
-    "version": "11.0.0-beta.26560.10",
-    "hash": "sha256-VfeV4ncy+w4NsGVbiWrHUkpQ46bLcu1O8QKgzMiNYck=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/11.0.0-beta.26560.10/microsoft.dotnet.helix.jobmonitor.11.0.0-beta.26560.10.nupkg"
+    "version": "11.0.0-beta.26607.5",
+    "hash": "sha256-UnF2LIYAmoMbNUIl6KDSVcWvbja6YUcjebz24+DIDhs=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.helix.jobmonitor/11.0.0-beta.26607.5/microsoft.dotnet.helix.jobmonitor.11.0.0-beta.26607.5.nupkg"
   },
   {
     "pname": "Microsoft.DotNet.XliffTasks",
-    "version": "11.0.0-beta.26560.10",
-    "hash": "sha256-x+ewex9aghyicggimeI9XA6KtXrbHdn5iP/++KB35vM=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/11.0.0-beta.26560.10/microsoft.dotnet.xlifftasks.11.0.0-beta.26560.10.nupkg"
+    "version": "11.0.0-beta.26607.5",
+    "hash": "sha256-n3YV2OwL30iUP9Jbus2OePoyrV9SmpbWGjZV+V+hWYM=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/1a5f89f6-d8da-4080-b15f-242650c914a8/nuget/v3/flat2/microsoft.dotnet.xlifftasks/11.0.0-beta.26607.5/microsoft.dotnet.xlifftasks.11.0.0-beta.26607.5.nupkg"
   },
   {
     "pname": "Microsoft.Extensions.Configuration",
@@ -469,9 +469,9 @@
   },
   {
     "pname": "NuGet.Versioning",
-    "version": "8.2.0-rc.6111",
-    "hash": "sha256-4W/ZjbuVybrLFTzlqR+Zm8DAr08RvYjRXGBzsRbblHI=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.2.0-rc.6111/nuget.versioning.8.2.0-rc.6111.nupkg"
+    "version": "8.3.0-rc.10413",
+    "hash": "sha256-wQjtX5suI661tHPffjUoVQ6vy00ZMQwdLx+LqVj+WWc=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/nuget.versioning/8.3.0-rc.10413/nuget.versioning.8.3.0-rc.10413.nupkg"
   },
   {
     "pname": "PolyType",
@@ -487,9 +487,9 @@
   },
   {
     "pname": "Roslyn.Diagnostics.Analyzers",
-    "version": "5.13.0-1.26516.4",
-    "hash": "sha256-jWcKj8IbVV56+EHmF025Zapl3qGHQXQome+LnPt3e4I=",
-    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.13.0-1.26516.4/roslyn.diagnostics.analyzers.5.13.0-1.26516.4.nupkg"
+    "version": "5.14.0-1.26565.1",
+    "hash": "sha256-lIvaA4ZcrmlXUg8qHgM1wJNH8yuUUo3PPpA+eWNMGnQ=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/d1622942-d16f-48e5-bc83-96f4539e7601/nuget/v3/flat2/roslyn.diagnostics.analyzers/5.14.0-1.26565.1/roslyn.diagnostics.analyzers.5.14.0-1.26565.1.nupkg"
   },
   {
     "pname": "SQLitePCLRaw.bundle_green",
@@ -635,6 +635,12 @@
     "hash": "sha256-c9MlDKJfj63YRvl7brRBNs59olrmbL+G1A6oTS8ytEc=",
     "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.io.filesystem.accesscontrol/5.0.0/system.io.filesystem.accesscontrol.5.0.0.nupkg"
   },
+  {
+    "pname": "System.IO.Hashing",
+    "version": "10.0.14",
+    "hash": "sha256-hpF7r7Y0xNBt1/B8X3RRQf6iIPZOE+dldoDoHaxo+UE=",
+    "url": "https://pkgs.dev.azure.com/dnceng/9ee6d478-d288-47f7-aacc-f6e6d082ae6d/_packaging/45bacae2-5efb-47c8-91e5-8ec20c22b4f8/nuget/v3/flat2/system.io.hashing/10.0.14/system.io.hashing.10.0.14.nupkg"
+  },
   {
     "pname": "System.IO.Pipelines",
     "version": "10.0.10",
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index 53a46c51e973..24c26090e5a7 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -41,18 +41,18 @@ in
 buildDotnetModule (finalAttrs: {
   inherit pname dotnet-sdk dotnet-runtime;
 
-  vsVersion = "11.9.41-prerelease";
+  vsVersion = "11.15.9-prerelease";
   src = fetchFromGitHub {
     owner = "dotnet";
     repo = "roslyn";
     rev = "VSCode-CSharp-${finalAttrs.vsVersion}";
-    hash = "sha256-1mBgW5EWGJpND57lQ/5XqTevsgno3dIBRJWr4zLTMzM=";
+    hash = "sha256-/4vJBIP8UMvvytKDb6s7ZKc3wGFfXY+MZMzwbxuSdOk=";
   };
 
   # versioned independently from vscode-csharp
   # "roslyn" in here:
   # https://github.com/dotnet/vscode-csharp/blob/main/package.json
-  version = "5.14.0-1.26561.8";
+  version = "5.15.0-1.26609.1";
   projectFile = map (project: "src/LanguageServer/${project}/${project}.csproj") projects;
   useDotnetFromEnv = true;
   nugetDeps = ./deps.json;
