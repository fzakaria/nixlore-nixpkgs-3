From: "GTrunsec" <gtrunsec@hardenedlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] zeek: add GTrunSec as maintainer
Date: Fri, 01 May 2020 05:29:53 +0000
Message-ID: <86435.patch.136be9fed863@nixpkgs.nixlore.dev>
In-Reply-To: <86435@nixpkgs.nixlore.dev>
References: <86435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86435/commits/136be9fed863fdd6731f221fcde7669cc8e555b7
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ids/zeek/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ids/zeek/default.nix b/pkgs/applications/networking/ids/zeek/default.nix
index 0a3f633762f7..dd11fde92d2f 100644
--- a/pkgs/applications/networking/ids/zeek/default.nix
+++ b/pkgs/applications/networking/ids/zeek/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     description = "Powerful network analysis framework much different from a typical IDS";
     homepage = "https://www.zeek.org";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ pSub marsam tobim ];
+    maintainers = with maintainers; [ pSub marsam tobim GTrunSec ];
     platforms = platforms.unix;
   };
 }
