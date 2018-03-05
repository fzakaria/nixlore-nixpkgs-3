From: "Patrick Hilhorst" <philhorst@science.ru.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix license
Date: Mon, 05 Mar 2018 23:44:22 +0000
Message-ID: <36363.patch.f3c5939ac90c@nixpkgs.nixlore.dev>
In-Reply-To: <36363@nixpkgs.nixlore.dev>
References: <36363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36363/commits/f3c5939ac90c551cecc768d091417a8adbc7ccb8
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/wk-switch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/wk-switch.nix b/pkgs/applications/window-managers/i3/wk-switch.nix
index 04c99d500a1d..577a86b05623 100644
--- a/pkgs/applications/window-managers/i3/wk-switch.nix
+++ b/pkgs/applications/window-managers/i3/wk-switch.nix
@@ -29,7 +29,7 @@ python2Packages.buildPythonApplication rec {
     description = "XMonad-like workspace switching for i3";
     maintainers = with maintainers; [ synthetica ];
     platforms = platforms.linux;
-    license = licenses.gpl3Plus;
+    license = licenses.mit;
     homepage = https://travisf.net/i3-wk-switcher;
   };
 }
