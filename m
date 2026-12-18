From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/92] openbao: 2.7.3 -> 2.7.4
Date: Fri, 18 Dec 2026 20:42:49 +0000
Message-ID: <604396.patch.7f96c31d3e6f@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/7f96c31d3e6fbb8dffbc0bf51f9ca2a0250fa7a3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openbao/openbao/releases/tag/v2.7.4

diff: https://github.com/openbao/openbao/compare/v2.7.3...v2.7.4
(cherry picked from commit 4a6ad2590f892089b934ce4d47fbfed2eca333aa)
---
 pkgs/by-name/op/openbao/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index f16e423ecc98..0cf5e86e4220 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -12,16 +12,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "openbao";
-  version = "2.7.3";
+  version = "2.7.4";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gUF25hjy6DOAqjlMhUvyzhu8rhSU5eQm6qhxI8KVp1o=";
+    hash = "sha256-otfzEE66lfIT6C0GQJ6KxiEb6fIXr02iDN4wo1un07c=";
   };
 
-  vendorHash = "sha256-cc3sKhXlgYNmKYAVZp6uR1l3IEQbPkVNb2jfdnLV1VY=";
+  vendorHash = "sha256-aMBLBMmQDJvMqSzlufRm0CfXyt3DcExeV1XDuvHEvPM=";
 
   proxyVendor = true;
 
