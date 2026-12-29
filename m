From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immichframe: change from spam link to legit link
Date: Tue, 29 Dec 2026 14:52:06 +0000
Message-ID: <608957.patch.3297981c8aad@nixpkgs.nixlore.dev>
In-Reply-To: <608957@nixpkgs.nixlore.dev>
References: <608957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608957/commits/3297981c8aad80667f71b0a0bbfba07d711b9686
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cde0e0b246c87cf95c0e171f9763b465651a7091)
---
 nixos/modules/services/web-apps/immichframe.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/immichframe.nix b/nixos/modules/services/web-apps/immichframe.nix
index cbe7d57bab7b..6f930de9e366 100644
--- a/nixos/modules/services/web-apps/immichframe.nix
+++ b/nixos/modules/services/web-apps/immichframe.nix
@@ -48,7 +48,7 @@ in
                       Consider using {option}`ApiKeyFile` instead.
 
                       See
-                      <https://immichframe.online/docs/getting-started/configuration#api-key-permissions>
+                      <https://immichframe.dev/docs/getting-started/configuration#api-key-permissions>
                       for details on what permissions this key needs.
                     '';
                   };
@@ -59,7 +59,7 @@ in
                       File containing an API key to talk to the Immich server.
 
                       See
-                      <https://immichframe.online/docs/getting-started/configuration#api-key-permissions>
+                      <https://immichframe.dev/docs/getting-started/configuration#api-key-permissions>
                       for details on what permissions this key needs.
                     '';
                   };
@@ -69,7 +69,7 @@ in
 
             description = ''
               Accounts configuration, multiple are permitted. See
-              <https://immichframe.online/docs/getting-started/configuration>.
+              <https://immichframe.dev/docs/getting-started/configuration>.
             '';
           };
         };
@@ -77,7 +77,7 @@ in
       default = { };
       description = ''
         Configuration for ImmichFrame. See
-        <https://immichframe.online/docs/getting-started/configuration> for
+        <https://immichframe.dev/docs/getting-started/configuration> for
         options and defaults.
       '';
     };
