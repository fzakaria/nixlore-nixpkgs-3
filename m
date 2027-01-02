From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sftpgo-plugin-auth: 1.0.19 -> 1.0.20
Date: Sat, 02 Jan 2027 05:41:33 +0000
Message-ID: <610443.patch.4467089e29a4@nixpkgs.nixlore.dev>
In-Reply-To: <610443@nixpkgs.nixlore.dev>
References: <610443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610443/commits/4467089e29a44026144998b192a3c51e021e6ac5
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sftpgo-plugin-auth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
index d55ca812f147..15ea0b65b55f 100644
--- a/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
+++ b/pkgs/by-name/sf/sftpgo-plugin-auth/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "sftpgo-plugin-auth";
-  version = "1.0.19";
+  version = "1.0.20";
 
   src = fetchFromGitHub {
     owner = "sftpgo";
     repo = "sftpgo-plugin-auth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hOtUBXVo58uOC7vSBU/xP+H63mz4wWAi3+TBnB2JPjA=";
+    hash = "sha256-NWlm1u13ItpAsqRep8S3sqB/b3iFcAC9N0SqdoFKIOE=";
   };
 
-  vendorHash = "sha256-HctQYOgP9h71f9Dcz8nXr+D5Idx9UjeSs3LEBw5zEnA=";
+  vendorHash = "sha256-bQ9SqAkHNN+3TrAj604PiUDqt2dgoOKLdOd2c1AiFfI=";
 
   ldflags = [ "-s" ];
 
