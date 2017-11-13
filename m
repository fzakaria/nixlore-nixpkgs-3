From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quartz-wm: add myself as maintainer
Date: Mon, 13 Nov 2017 06:44:23 +0000
Message-ID: <31590.patch.a2bce20390fa@nixpkgs.nixlore.dev>
In-Reply-To: <31590@nixpkgs.nixlore.dev>
References: <31590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31590/commits/a2bce20390fa6ce91f0b6ccdc7a5f7aec7373768
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/quartz-wm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
index ce129773b57b..d724a81debbb 100644
--- a/pkgs/servers/x11/quartz-wm/default.nix
+++ b/pkgs/servers/x11/quartz-wm/default.nix
@@ -24,5 +24,6 @@ in stdenv.mkDerivation {
   meta = with lib; {
     license = licenses.apsl20;
     platforms = platforms.darwin;
+    maintainers = with maintainers; [ matthewbauer ];
   };
 }
