From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] linux_zen.rtl8814au: fix version date
Date: Thu, 21 May 2026 14:28:56 +0000
Message-ID: <522675.patch.6ac7535baf12@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/6ac7535baf1264482ea16003ceda8beba6ae3568
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/morrownr/8814au/commit/810573647b837d88c4191597a0ea6d226f69f64c was made at 2024-04-25
---
 pkgs/os-specific/linux/rtl8814au/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8814au/default.nix b/pkgs/os-specific/linux/rtl8814au/default.nix
index 3e6a8d61be14..d4054d973b47 100644
--- a/pkgs/os-specific/linux/rtl8814au/default.nix
+++ b/pkgs/os-specific/linux/rtl8814au/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "rtl8814au";
-  version = "${kernel.version}-unstable-2024-05-26";
+  version = "${kernel.version}-unstable-2024-04-25";
 
   src = fetchFromGitHub {
     owner = "morrownr";
