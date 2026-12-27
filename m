From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ibus: add pineapplehunter as maintainer
Date: Sun, 27 Dec 2026 15:46:25 +0000
Message-ID: <608107.patch.ea8b7e937033@nixpkgs.nixlore.dev>
In-Reply-To: <608107@nixpkgs.nixlore.dev>
References: <608107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608107/commits/ea8b7e9370333c35800ab5539e6420d9634bad1e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2b145c482a96ed7354fa575b101bc42b30feca4)
---
 pkgs/by-name/ib/ibus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 326ae29911e5..be96e77ee4ed 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -216,6 +216,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     mainProgram = "ibus";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.pineapplehunter ];
   };
 })
