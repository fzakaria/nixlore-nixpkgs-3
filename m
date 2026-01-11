From: "qacow37" <daily.cow37@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] vimPlugins.cord-nvim: add qacow37 to maintainers
Date: Sun, 11 Jan 2026 05:17:22 +0000
Message-ID: <478929.patch.ecb2ad30e2e4@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/ecb2ad30e2e46bbf64408addd852ca84cb55251f
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
