From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.external-mail-warning: 1.3.1 -> 1.7.2
Date: Fri, 01 Jan 2027 20:46:47 +0000
Message-ID: <610280.patch.22d09c11dc21@nixpkgs.nixlore.dev>
In-Reply-To: <610280@nixpkgs.nixlore.dev>
References: <610280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610280/commits/22d09c11dc21353cd4efccb48ccf1628aea3b49c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..4d5b483c1738 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -96,10 +96,10 @@ in
   });
   external-mail-warning = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-external-mail-warning";
-    version = "1.3.1";
+    version = "1.7.2";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/external-mail-warning/${finalAttrs.version}";
-      hash = "sha256-J0+WCqc8GGw8txZ1g/4JhnivcLA5iuZOQdlXuUSJMxA=";
+      hash = "sha256-/gvyPyPYgzYFPlhPz2u6JXoqlu8JKSG8vzNJv0OOLKQ=";
       extension = "zip";
       stripRoot = false;
     };
