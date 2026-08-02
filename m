From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qmplay2: 26.06.27 -> 26.08.02
Date: Sun, 02 Aug 2026 19:02:51 +0000
Message-ID: <548515.patch.bdb9beff28d7@nixpkgs.nixlore.dev>
In-Reply-To: <548515@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515/commits/bdb9beff28d7f4ba9bc6a833d4d524d60759a0a4
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
index a1a2ab5fdd01..2e40bfe1ca51 100644
--- a/pkgs/by-name/qm/qmplay2/sources.nix
+++ b/pkgs/by-name/qm/qmplay2/sources.nix
@@ -5,13 +5,13 @@
     let
       self = {
         pname = "qmplay2";
-        version = "26.06.27";
+        version = "26.08.02";
 
         src = fetchFromGitHub {
           owner = "zaps166";
           repo = "QMPlay2";
           tag = self.version;
-          hash = "sha256-8PY6s74unLgwDFlyiHHCWrsatdI05obbREOICZoI+lU=";
+          hash = "sha256-5y39RylYa+dvgAtxg1fh4y8UOJwPoKRfmrc0gGwL7vk=";
         };
       };
     in
@@ -21,13 +21,13 @@
     let
       self = {
         pname = "vulkan-headers";
-        version = "1.4.350";
+        version = "1.4.358";
 
         src = fetchFromGitHub {
           owner = "KhronosGroup";
           repo = "Vulkan-Headers";
           tag = "v${self.version}";
-          hash = "sha256-RcUVurC+Rc0MyWpQLaLVmdn7FZO1GWWzTZZAOwvKwb4=";
+          hash = "sha256-SrfDWSp7DmGHT+fM09gry9L4x6BDWxoUi3Qtbi1qg2I=";
         };
       };
     in
