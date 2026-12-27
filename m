From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/friagte: fix typos
Date: Sun, 27 Dec 2026 22:37:32 +0000
Message-ID: <608253.patch.31c2f8933ffd@nixpkgs.nixlore.dev>
In-Reply-To: <608253@nixpkgs.nixlore.dev>
References: <608253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608253/commits/31c2f8933ffdfa36c9691943ce5e05378a9a562b
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 18cf857f65e6..4b4bc539452c 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -177,7 +177,7 @@ in
 
     hostname = mkOption {
       type = str;
-      example = "frigate.exampe.com";
+      example = "frigate.example.com";
       description = ''
         Hostname of the nginx vhost to configure.
 
@@ -219,7 +219,7 @@ in
         pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform
         && (!pkgs.stdenv.hostPlatform.isAarch64);
       defaultText = literalExpression ''
-        pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform && !(pkgs.stdenv.hostPlaform.isAarch64)
+        pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform && !(pkgs.stdenv.hostPlatform.isAarch64)
       '';
       description = ''
         Whether to check the configuration at build time.
