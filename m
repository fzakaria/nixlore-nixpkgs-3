From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dnnl: Add alias from mkldnn
Date: Tue, 03 Sep 2019 15:48:20 +0000
Message-ID: <68014.patch.6cac33c2d270@nixpkgs.nixlore.dev>
In-Reply-To: <68014@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014/commits/6cac33c2d27055c72de0cfc0694653b9c6c96cbb
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 202590f626f4..5d156c5545c7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -212,6 +212,7 @@ mapAliases ({
   # so package reduced to alias
   mesa_drivers = mesa.drivers;
   midoriWrapper = midori; # added 2015-01
+  mkldnn = dnnl; # added 2019-09-10
   mlt-qt5 = libsForQt5.mlt;  # added 2015-12-19
   mobile_broadband_provider_info = mobile-broadband-provider-info; # added 2018-02-25
   module_init_tools = kmod; # added 2016-04-22
