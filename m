From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulwark-plugins.smime: 1.0.2 -> 1.6.0
Date: Sun, 20 Dec 2026 09:34:04 +0000
Message-ID: <605006.patch.952a416634d0@nixpkgs.nixlore.dev>
In-Reply-To: <605006@nixpkgs.nixlore.dev>
References: <605006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605006/commits/952a416634d09e566034ac4422236ad50c265b3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulwark/plugins.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/plugins.nix b/pkgs/by-name/bu/bulwark/plugins.nix
index a3c55ac1ded8..033735a7b0c8 100644
--- a/pkgs/by-name/bu/bulwark/plugins.nix
+++ b/pkgs/by-name/bu/bulwark/plugins.nix
@@ -226,10 +226,10 @@ in
   });
   smime = mkBulwarkPlugin (finalAttrs: {
     pname = "bulwark-plugin-smime";
-    version = "1.0.2";
+    version = "1.6.0";
     src = fetchzip {
       url = "https://extensions.bulwarkmail.org/api/v1/bundle/smime/${finalAttrs.version}";
-      hash = "sha256-BGOOkZu3EHCo4uM+g4B81B+6BoXGLlq++hfbevfpWVc=";
+      hash = "sha256-39fpZMet7zgNSeRn8Y3habZAwX1BSfiNM/7Ic84ftGE=";
       extension = "zip";
       stripRoot = false;
     };
