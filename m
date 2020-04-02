From: "paki23" <pk93@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/langtool: fix typo
Date: Thu, 02 Apr 2020 15:15:03 +0000
Message-ID: <84115.patch.c6cfb8f97896@nixpkgs.nixlore.dev>
In-Reply-To: <84115@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115/commits/c6cfb8f97896ecb3360925500c7446b07b141b13
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/languagetool.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
index 25ea4d154584..a97382c7fc9b 100644
--- a/nixos/modules/services/web-apps/languagetool.nix
+++ b/nixos/modules/services/web-apps/languagetool.nix
@@ -7,7 +7,7 @@ let
 in
 {
   options.services.languageToolHttp = {
-    enable = mkEnableOption "the LanguagTool http server";
+    enable = mkEnableOption "the LanguageTool http server";
     allowBrowserPluginAccess = mkEnableOption "access from the browser plugin";
     public = mkEnableOption ''
       access this server from anywhere, not only localhost.
@@ -16,7 +16,7 @@ in
     '';
     settings = mkOption {
       description = ''
-        Contents of the configuration file. ${confDoc}
+        Content of the configuration file. ${confDoc}
       '';
       inherit (format) type;
       default = { };
