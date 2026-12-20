From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.spam-score: 1.0.0 -> 1.2.0
Date: Sun, 20 Dec 2026 10:04:47 +0000
Message-ID: <605016.patch.3e33526ef563@nixpkgs.nixlore.dev>
In-Reply-To: <605016@nixpkgs.nixlore.dev>
References: <605016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605016/commits/3e33526ef5630be6282d45451f87bfc7b42417c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..751c4ac54f5e 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -242,10 +242,10 @@ in
   });
   spam-score = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-spam-score";
-    version = "1.0.0";
+    version = "1.2.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/spam-score/${finalAttrs.version}";
-      hash = "sha256-JmT/r4Xhn9NiiAnPfya6EqWvpW3wpJFXjNpzmznMDcE=";
+      hash = "sha256-9L5mebLQCU/n9dfyKLn1jdQF2r7lT11dRD+NVsfFlYA=";
       extension = "zip";
       stripRoot = false;
     };
