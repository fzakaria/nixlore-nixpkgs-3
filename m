From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kakounePlugins: alphabetize package list
Date: Tue, 27 Aug 2019 22:39:35 +0000
Message-ID: <67593.patch.409d5090d1c4@nixpkgs.nixlore.dev>
In-Reply-To: <67593@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593/commits/409d5090d1c4e179eca9c049a98188a4fd843a87
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/plugins/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/kakoune/plugins/default.nix b/pkgs/applications/editors/kakoune/plugins/default.nix
index 33cf295541f5..f53d345d49ed 100644
--- a/pkgs/applications/editors/kakoune/plugins/default.nix
+++ b/pkgs/applications/editors/kakoune/plugins/default.nix
@@ -2,9 +2,10 @@
 
 {
   inherit parinfer-rust;
+
+  kak-auto-pairs = pkgs.callPackage ./kak-auto-pairs.nix { };
+  kak-buffers = pkgs.callPackage ./kak-buffers.nix { };
   kak-fzf = pkgs.callPackage ./kak-fzf.nix { };
   kak-powerline = pkgs.callPackage ./kak-powerline.nix { };
-  kak-auto-pairs = pkgs.callPackage ./kak-auto-pairs.nix { };
   kak-vertical-selection = pkgs.callPackage ./kak-vertical-selection.nix { };
-  kak-buffers = pkgs.callPackage ./kak-buffers.nix { };
 }
