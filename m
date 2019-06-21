From: "cw" <cw@polycular.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] elixir_1_9: 1.9.0-rc.0 -> 1.9.0
Date: Fri, 21 Jun 2019 09:11:56 +0000
Message-ID: <63606.patch.056ba630ddf8@nixpkgs.nixlore.dev>
In-Reply-To: <63606@nixpkgs.nixlore.dev>
References: <63606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63606/commits/056ba630ddf8a0005c9342baded9499906e0de21
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/1.9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/1.9.nix b/pkgs/development/interpreters/elixir/1.9.nix
index 728b7b123196..622f2343c6e1 100644
--- a/pkgs/development/interpreters/elixir/1.9.nix
+++ b/pkgs/development/interpreters/elixir/1.9.nix
@@ -1,7 +1,7 @@
 { mkDerivation }:
 
 mkDerivation rec {
-  version = "1.9.0-rc.0";
-  sha256 = "0pid607xbgqghljz2mcgqbjxkxsyq16c60kvnmkq680wk8g5ni72";
+  version = "1.9.0";
+  sha256 = "0yfqh07wjgm10v6acn5pw8l8jndjly5kpzgw4harlj81wcaymlsw";
   minimumOTPVersion = "20";
 }
