From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] csharp-ls: 0.28.0 -> 0.30.0
Date: Sat, 21 Nov 2026 12:31:30 +0000
Message-ID: <591265.patch.2e13ee8f4d50@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/2e13ee8f4d50587f62bd05b640c6d58f2a4b9a9b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/razzmatazz/csharp-language-server/compare/0.28.0...0.30.0

Changelog: https://github.com/razzmatazz/csharp-language-server/releases/tag/0.30.0
---
 pkgs/by-name/cs/csharp-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
index e97883b51ddb..5b8e136ae7f2 100644
--- a/pkgs/by-name/cs/csharp-ls/package.nix
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 let
-  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_11_0;
 in
 
 buildDotnetGlobalTool (finalAttrs: {
   pname = "csharp-ls";
-  version = "0.28.0";
+  version = "0.30.0";
 
-  nugetHash = "sha256-j4FeTyJnQQaoJEvroH5LSwYuMVKOQEqoSJMS7/uMDgw=";
+  nugetHash = "sha256-Ue8juRNNLARrvAytfy4RouAlb9vYXTwUZ1m6miV1TxI=";
 
   inherit dotnet-sdk;
   dotnet-runtime = dotnet-sdk;
