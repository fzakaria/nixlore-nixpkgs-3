From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshuttle: 2.0.0 -> 2.1.0
Date: Thu, 17 Dec 2026 06:48:54 +0000
Message-ID: <603530.patch.64d3ff9c1b6c@nixpkgs.nixlore.dev>
In-Reply-To: <603530@nixpkgs.nixlore.dev>
References: <603530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603530/commits/64d3ff9c1b6cfb5d2d3719ce7fdc83694aa57308
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshuttle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sshuttle/package.nix b/pkgs/by-name/ss/sshuttle/package.nix
index f122dd847ee5..8df9f6df0e45 100644
--- a/pkgs/by-name/ss/sshuttle/package.nix
+++ b/pkgs/by-name/ss/sshuttle/package.nix
@@ -16,14 +16,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sshuttle";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sshuttle";
     repo = "sshuttle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0hrk1te20OcCvAFRkkBPTpv2A5w9EpF5ETIcheofG8o=";
+    hash = "sha256-m3pkd4nwJWnNV1FrdIeM74AcuM3PCFd//oHivR0KiYM=";
   };
 
   build-system = [ python3Packages.hatchling ];
