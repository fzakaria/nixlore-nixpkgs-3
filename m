From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc-client-cli: 1.25.1 -> 1.25.2
Date: Tue, 15 Dec 2026 07:46:33 +0000
Message-ID: <602671.patch.cf24e44407fc@nixpkgs.nixlore.dev>
In-Reply-To: <602671@nixpkgs.nixlore.dev>
References: <602671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602671/commits/cf24e44407fc74843c01520ef151ce0930304528
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc-client-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grpc-client-cli/package.nix b/pkgs/by-name/gr/grpc-client-cli/package.nix
index a09984731c24..996c87eb5152 100644
--- a/pkgs/by-name/gr/grpc-client-cli/package.nix
+++ b/pkgs/by-name/gr/grpc-client-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "grpc-client-cli";
-  version = "1.25.1";
+  version = "1.25.2";
 
   src = fetchFromGitHub {
     owner = "vadimi";
     repo = "grpc-client-cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-dYabh9TiEt26u/zTRZJ1h+gxjRZJgOdGW3hk/K+wZ3w=";
+    sha256 = "sha256-Qoey2SpYUqPQHLmCo3WdkBYCGEUIwrpir62HH9QfBl0=";
   };
 
-  vendorHash = "sha256-PdNv9/DzLNwIvHReyJkqc6ZjgfXNuMAsuw+7LjllfsA=";
+  vendorHash = "sha256-b3I7LarvGFZiR3U2e4/JRL7J4YVMwyhPZaVsXpoegts=";
 
   meta = {
     description = "Generic gRPC command line client";
