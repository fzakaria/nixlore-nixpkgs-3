From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.spam-score: 1.0.0 -> 1.2.1
Date: Fri, 01 Jan 2027 21:49:12 +0000
Message-ID: <610315.patch.a2afaca80b07@nixpkgs.nixlore.dev>
In-Reply-To: <610315@nixpkgs.nixlore.dev>
References: <610315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610315/commits/a2afaca80b0734591da3326db4dde3cd4c685449
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..943467cc44a3 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -242,10 +242,10 @@ in
   });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
-    version = "1.0.0";
+    version = "1.2.1";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/spam-score/${finalAttrs.version}";
-      hash = "sha256-JmT/r4Xhn9NiiAnPfya6EqWvpW3wpJFXjNpzmznMDcE=";
+      hash = "sha256-qECB5++5A3PFdqZgpOpGYeix/iwYunGEcjbMXMvTDc8=";
       extension = "zip";
       stripRoot = false;
     };
