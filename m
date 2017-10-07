From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sxhkd: add vyp as maintainer
Date: Sat, 07 Oct 2017 10:00:22 +0000
Message-ID: <30184.patch.76be57c07e22@nixpkgs.nixlore.dev>
In-Reply-To: <30184@nixpkgs.nixlore.dev>
References: <30184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30184/commits/76be57c07e229d5fd0d30dded76c7d4cc90dbc62
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sxhkd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/sxhkd/default.nix b/pkgs/applications/window-managers/sxhkd/default.nix
index a89c6df7e088..66398e0a0c79 100644
--- a/pkgs/applications/window-managers/sxhkd/default.nix
+++ b/pkgs/applications/window-managers/sxhkd/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
     description = "Simple X hotkey daemon";
     homepage = "https://github.com/baskerville/sxhkd";
     license = licenses.bsd2;
+    maintainers = with maintainers; [ vyp ];
     platforms = platforms.linux;
   };
 }
