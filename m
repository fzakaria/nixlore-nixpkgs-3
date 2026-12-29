From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immichframe: change from spam link to legit link
Date: Tue, 29 Dec 2026 14:52:16 +0000
Message-ID: <608958.patch.eb6b9c5a71dd@nixpkgs.nixlore.dev>
In-Reply-To: <608958@nixpkgs.nixlore.dev>
References: <608958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608958/commits/eb6b9c5a71dd60cac4bbf9e47dd86c28e5a52ea6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cde0e0b246c87cf95c0e171f9763b465651a7091)
---
 nixos/modules/services/web-apps/immichframe.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/immichframe.nix b/nixos/modules/services/web-apps/immichframe.nix
index 147b9912a3b4..31acfa9ea675 100644
--- a/nixos/modules/services/web-apps/immichframe.nix
+++ b/nixos/modules/services/web-apps/immichframe.nix
@@ -66,7 +66,7 @@ in
                       Consider using {option}`ApiKeyFile` instead.
 
                       See
-                      <https://immichframe.online/docs/getting-started/configuration#api-key-permissions>
+                      <https://immichframe.dev/docs/getting-started/configuration#api-key-permissions>
                       for details on what permissions this key needs.
                     '';
                   };
@@ -77,7 +77,7 @@ in
                       File containing an API key to talk to the Immich server.
 
                       See
-                      <https://immichframe.online/docs/getting-started/configuration#api-key-permissions>
+                      <https://immichframe.dev/docs/getting-started/configuration#api-key-permissions>
                       for details on what permissions this key needs.
                     '';
                   };
@@ -87,7 +87,7 @@ in
 
             description = ''
               Accounts configuration, multiple are permitted. See
-              <https://immichframe.online/docs/getting-started/configuration>.
+              <https://immichframe.dev/docs/getting-started/configuration>.
             '';
           };
         };
@@ -95,7 +95,7 @@ in
       default = { };
       description = ''
         Configuration for ImmichFrame. See
-        <https://immichframe.online/docs/getting-started/configuration> for
+        <https://immichframe.dev/docs/getting-started/configuration> for
         options and defaults.
       '';
     };
