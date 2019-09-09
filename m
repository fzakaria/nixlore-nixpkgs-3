From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] systemd: add myself as maintainer
Date: Mon, 09 Sep 2019 06:15:35 +0000
Message-ID: <68339.patch.9c06aae94ad4@nixpkgs.nixlore.dev>
In-Reply-To: <68339@nixpkgs.nixlore.dev>
References: <68339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68339/commits/9c06aae94ad42aba50c7ff3c503ddcb362f4a80e
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 6f26a6b649fd..90b33e183cef 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -231,6 +231,6 @@ in stdenv.mkDerivation {
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
     priority = 10;
-    maintainers = [ maintainers.eelco ];
+    maintainers = with maintainers; [ eelco andir ];
   };
 }
