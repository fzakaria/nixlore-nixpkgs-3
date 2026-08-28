From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] crc: 2.64.0 -> 2.66.0
Date: Fri, 28 Aug 2026 20:54:29 +0000
Message-ID: <557507.patch.217ff832fcfb@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/217ff832fcfbf21b64bcc58da31bc54d6818aba2
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205429.JIXVHF3OMx-Dn0o7c_hH4c5IIte6oAQS15z8nbdHSLU@z>

---
 pkgs/by-name/cr/crc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cr/crc/package.nix b/pkgs/by-name/cr/crc/package.nix
index 07e1b6880105..61e69acc2999 100644
--- a/pkgs/by-name/cr/crc/package.nix
+++ b/pkgs/by-name/cr/crc/package.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  openShiftVersion = "4.22.14";
-  okdVersion = "4.22.0-okd-scos.10";
-  microshiftVersion = "4.22.13";
+  openShiftVersion = "5.0.3";
+  okdVersion = "5.0.0-okd-scos.4";
+  microshiftVersion = "5.0.3";
   writeKey = "$(MODULEPATH)/pkg/crc/segment.WriteKey=cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitCommit = "4580927327065845e871d77765a92a17500629b7";
-  gitHash = "sha256-8FT6vGVpuestM9OmeGDQvi1mBBsIN0IyV0WFmtK1z/w=";
+  gitCommit = "4ea4b018f662c806a94e3084067fc9d714270219";
+  gitHash = "sha256-JtQff8LOBxAf5KYhmljRKOZ0KMpbFrSkce+dW4ayppI=";
 in
 buildGoModule (finalAttrs: {
   pname = "crc";
-  version = "2.64.0";
+  version = "2.66.0";
 
   src = fetchFromGitHub {
     owner = "crc-org";
