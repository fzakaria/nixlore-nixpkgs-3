From: "qacow37" <daily.cow37@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] vimPlugins.cord-nvim: add qacow37 to maintainers
Date: Sat, 21 Nov 2026 12:32:14 +0000
Message-ID: <591265.patch.93830595e314@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/93830595e3141f68551e292eacb6c65dc6f010e7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123214.vzpF1ZsBAm810DcjB57xSrDZWuQu5N1y5EtYHwhz0rc@z>

---
 .../editors/vim/plugins/non-generated/cord-nvim/default.nix  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index 44432116683d..a9e5e0920846 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -71,6 +71,9 @@ vimUtils.buildVimPlugin {
     homepage = "https://github.com/vyfor/cord.nvim";
     license = lib.licenses.asl20;
     changelog = "https://github.com/vyfor/cord.nvim/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      qacow37
+    ];
   };
 }
