From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobgpd: 4.12.0 -> 4.13.0
Date: Fri, 01 Jan 2027 07:30:07 +0000
Message-ID: <610069.patch.e450bda729d9@nixpkgs.nixlore.dev>
In-Reply-To: <610069@nixpkgs.nixlore.dev>
References: <610069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610069/commits/e450bda729d93ae7e6ced17e5dd9734a58b64f32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobgpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gobgpd/package.nix b/pkgs/by-name/go/gobgpd/package.nix
index 6717b017040a..c431e849a93a 100644
--- a/pkgs/by-name/go/gobgpd/package.nix
+++ b/pkgs/by-name/go/gobgpd/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gobgpd";
-  version = "4.12.0";
+  version = "4.13.0";
 
   src = fetchFromGitHub {
     owner = "osrg";
     repo = "gobgp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wfk+B0o6WBZXZMAR+CmrhVnaAaEcN+HvXln0nVYNDDs=";
+    hash = "sha256-J426wWyur0capeChikoYeaQBOVK9L1QBqu65TVRrEFs=";
   };
 
-  vendorHash = "sha256-qQrA5uR6f/MAWSV8Sn9eibUCXanV304LqDLzfJRdPSQ=";
+  vendorHash = "sha256-MpTkSdoOkk1WoBU/MMwH/k4WiQdWRyUO+HQyQM11uHc=";
 
   postConfigure = ''
     export CGO_ENABLED=0
