From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobgp: 4.12.0 -> 4.13.0
Date: Fri, 01 Jan 2027 07:29:53 +0000
Message-ID: <610068.patch.fa7d6b489fc8@nixpkgs.nixlore.dev>
In-Reply-To: <610068@nixpkgs.nixlore.dev>
References: <610068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610068/commits/fa7d6b489fc875e95e842fc2cd95c1336d7a607e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobgp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gobgp/package.nix b/pkgs/by-name/go/gobgp/package.nix
index b3b4b70d83c2..e0366a873562 100644
--- a/pkgs/by-name/go/gobgp/package.nix
+++ b/pkgs/by-name/go/gobgp/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gobgp";
-  version = "4.12.0";
+  version = "4.13.0";
 
   src = fetchFromGitHub {
     owner = "osrg";
     repo = "gobgp";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Wfk+B0o6WBZXZMAR+CmrhVnaAaEcN+HvXln0nVYNDDs=";
+    sha256 = "sha256-J426wWyur0capeChikoYeaQBOVK9L1QBqu65TVRrEFs=";
   };
 
-  vendorHash = "sha256-qQrA5uR6f/MAWSV8Sn9eibUCXanV304LqDLzfJRdPSQ=";
+  vendorHash = "sha256-MpTkSdoOkk1WoBU/MMwH/k4WiQdWRyUO+HQyQM11uHc=";
 
   postConfigure = ''
     export CGO_ENABLED=0
