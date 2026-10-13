From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] empire-compiler: 2.0.2 -> 2.0.4
Date: Tue, 13 Oct 2026 10:56:52 +0000
Message-ID: <573558.patch.184a4aa16fb8@nixpkgs.nixlore.dev>
In-Reply-To: <573558@nixpkgs.nixlore.dev>
References: <573558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573558/commits/184a4aa16fb8b3fd6c530a09e3e26748ca4cc6b9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/empire-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
index 0d8d8f9ab220..f70d42d75551 100644
--- a/pkgs/by-name/em/empire-compiler/package.nix
+++ b/pkgs/by-name/em/empire-compiler/package.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "empire-compiler";
-  version = "2.0.2";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "bc-security";
     repo = "empire-compiler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k0y7pk79Az4lyXAcFP260T8WgCJSfxfaAtgsytC3wBw=";
+    hash = "sha256-g4F169vW0hFVZ7i2XZRJZYHfnzcHyylk4lLlywWY0qM=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
