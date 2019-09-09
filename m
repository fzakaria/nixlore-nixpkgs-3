From: "Nikita Voloboev" <nikita.voloboev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 09 Sep 2019 19:37:36 +0000
Message-ID: <68373.patch.6d7862505070@nixpkgs.nixlore.dev>
In-Reply-To: <68373@nixpkgs.nixlore.dev>
References: <68373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68373/commits/6d7862505070cd28fb45f58f736f30d120e99410
X-GitHub-Login: nikivdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: symphorien <symphorien@users.noreply.github.com>
---
 pkgs/os-specific/darwin/wifi-password/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/wifi-password/default.nix b/pkgs/os-specific/darwin/wifi-password/default.nix
index 13cc857c79e3..801e180f7344 100644
--- a/pkgs/os-specific/darwin/wifi-password/default.nix
+++ b/pkgs/os-specific/darwin/wifi-password/default.nix
@@ -21,6 +21,6 @@ stdenv.mkDerivation rec {
     description = "Get the password of the wifi you're on";
     platforms = stdenv.lib.platforms.darwin;
     license = stdenv.lib.licenses.mit;
-    maintainer = stdenv.lib.maintainers.nikitavoloboev;
+    maintainers = [ stdenv.lib.maintainers.nikitavoloboev ];
   };
 }
