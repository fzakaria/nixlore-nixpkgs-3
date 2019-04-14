From: "markuskowa" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] numatop: improve description, as suggested during review (ty!)
Date: Sun, 14 Apr 2019 18:23:32 +0000
Message-ID: <59501.patch.50fc2e7382ce@nixpkgs.nixlore.dev>
In-Reply-To: <59501@nixpkgs.nixlore.dev>
References: <59501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59501/commits/50fc2e7382ce8ff21a65a44806680d9ef3a2ac97
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: dtzWill <github@wdtz.org>
---
 pkgs/os-specific/linux/numatop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/numatop/default.nix b/pkgs/os-specific/linux/numatop/default.nix
index 51d3e4c6d2ee..c41510f4f88f 100644
--- a/pkgs/os-specific/linux/numatop/default.nix
+++ b/pkgs/os-specific/linux/numatop/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   doCheck  = true;
 
   meta = with stdenv.lib; {
-    description = "observation tool for runtime memory locality characterization and analysis of processes and threads running on a NUMA system";
+    description = "Tool for runtime memory locality characterization and analysis of processes and threads on a NUMA system";
     homepage = https://01.org/numatop;
     license = licenses.bsd3;
     maintainers = with maintainers; [ dtzWill ];
