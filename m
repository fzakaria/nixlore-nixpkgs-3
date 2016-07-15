From: "J Phani Mahesh" <phanimahesh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] wmsystemtray: switch sf downloads to mirror://
Date: Fri, 15 Jul 2016 09:15:03 +0000
Message-ID: <16980.patch.61bce9208fac@nixpkgs.nixlore.dev>
In-Reply-To: <16980@nixpkgs.nixlore.dev>
References: <16980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16980/commits/61bce9208fac6b79d5fbfec7267c717fc03cd844
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/windowmaker/dockapps/wmsystemtray.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix b/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
index c28d090e0bd7..0d1ca29e12ca 100644
--- a/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
+++ b/pkgs/applications/window-managers/windowmaker/dockapps/wmsystemtray.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation {
   name = "wmsystemtray-1.4";
   src = fetchurl {
-     url = http://sourceforge.net/projects/wmsystemtray/files/wmsystemtray/wmsystemtray-1.4.tar.gz;
+     url = mirror://sourceforge/projects/wmsystemtray/files/wmsystemtray/wmsystemtray-1.4.tar.gz;
      sha256 = "8edef43691e9fff071000e29166c7c1ad420c0956e9068151061e881c8ac97e9";
   };
 
