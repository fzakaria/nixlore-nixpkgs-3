From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csharpier: 1.4.2 -> 1.4.3
Date: Fri, 25 Dec 2026 00:08:34 +0000
Message-ID: <607091.patch.90f291ce7e5c@nixpkgs.nixlore.dev>
In-Reply-To: <607091@nixpkgs.nixlore.dev>
References: <607091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607091/commits/90f291ce7e5cf09aa251b99be686c42feac4b457
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharpier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
index 1e2dcad6fc37..fa4349671c35 100644
--- a/pkgs/by-name/cs/csharpier/package.nix
+++ b/pkgs/by-name/cs/csharpier/package.nix
@@ -6,13 +6,13 @@
 
 buildDotnetGlobalTool {
   pname = "csharpier";
-  version = "1.4.2";
+  version = "1.4.3";
   executables = "csharpier";
 
   dotnet-sdk = dotnetCorePackages.sdk_11_0;
   dotnet-runtime = dotnetCorePackages.runtime_11_0;
 
-  nugetHash = "sha256-oUqMa388z2Ni4Q3E1pBIVdRwoRVQ5D+3z9WpQ1qops0=";
+  nugetHash = "sha256-Ji7olFfAu56MfAsSjixUbKoDELKnzcwZyz/pj+I6XOw=";
 
   meta = {
     description = "Opinionated code formatter for C#";
