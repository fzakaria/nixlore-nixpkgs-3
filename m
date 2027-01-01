From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] mattermost: 11.7.16 -> 11.7.18
Date: Fri, 01 Jan 2027 09:52:25 +0000
Message-ID: <610097.patch.be454ea4bb9d@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/be454ea4bb9dbd95487859088ee4016b35bf1709
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6afcf407d6bb6d06aff3047db29f3e48774ad72d)
---
 pkgs/by-name/ma/mattermost/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
index a88904968823..02e76ae74e5d 100644
--- a/pkgs/by-name/ma/mattermost/package.nix
+++ b/pkgs/by-name/ma/mattermost/package.nix
@@ -27,10 +27,10 @@
     #
     # Ensure you also check ../mattermostLatest/package.nix.
     regex = "^v(11\\.7\\.[0-9]+)$";
-    version = "11.7.16";
-    srcHash = "sha256-3a7glTg1AE3VEFyBxr2kbZj3oh+2t+LQsE4NJIdlwWw=";
-    vendorHash = "sha256-X4tuQhPdwh9Fo2AfyyI6bWtWp1HZmk/330r6Kx+6qTs=";
-    npmDepsHash = "sha256-NdZ5EyZnrVQ4xxm/JGCtymuIdkRVj6O27P5tUjvZqKA=";
+    version = "11.7.18";
+    srcHash = "sha256-8HgViWdDKCAnaAiJeSixp6iGq8FWZFAXrAayORoLYxU=";
+    vendorHash = "sha256-Abk3Cj/kwMywtc8MMoHoiql8jwhc4lZNFW24Mo3KfUg=";
+    npmDepsHash = "sha256-Y1ofzaooz01czA+MVpQjD3VjRE33qJl0hjgH0XsOgiE=";
     lockfileOverlay = ''
       .packages["node_modules/rollup"] |= (del(.resolved, .integrity) | .version = "2.80.0")
     '';
