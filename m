From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: 5.12.0 -> 5.13.0
Date: Wed, 23 Dec 2026 06:39:00 +0000
Message-ID: <606293.patch.d17733e57c50@nixpkgs.nixlore.dev>
In-Reply-To: <606293@nixpkgs.nixlore.dev>
References: <606293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606293/commits/d17733e57c50903889fc2a962fb5278d292445c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscontrol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
index 1f9a5d2f27b8..b5f5db588312 100644
--- a/pkgs/by-name/dn/dnscontrol/package.nix
+++ b/pkgs/by-name/dn/dnscontrol/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnscontrol";
-  version = "5.12.0";
+  version = "5.13.0";
 
   src = fetchFromGitHub {
     owner = "DNSControl";
     repo = "dnscontrol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q7tMtDf/SbHXiU5LjBTBIPBmKxcHYZ/ZXM1knmBWmko=";
+    hash = "sha256-edN9WoZPeaW1KPZMutXkX8rAogUHp/DiUAkrs1d0+TM=";
   };
 
-  vendorHash = "sha256-NMFfuvpaEFoOx16A7BCkhW0x9LKQx6BeSFOP997C9DY=";
+  vendorHash = "sha256-ACe0k3+yF+sSdm8zEEie4u5niVYDGd39dtBgm9xZkUE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
