From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] corundum: add meta.mainProgram
Date: Tue, 29 Dec 2026 04:55:58 +0000
Message-ID: <608806.patch.dbfc9260d35a@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/dbfc9260d35af4da7e09a6285d6c0bef92539cc8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/co/corundum/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/corundum/package.nix b/pkgs/by-name/co/corundum/package.nix
index ef8880aadc2c..d7b5e01ed9f9 100644
--- a/pkgs/by-name/co/corundum/package.nix
+++ b/pkgs/by-name/co/corundum/package.nix
@@ -12,6 +12,7 @@ bundlerApp {
   passthru.updateScript = null;
 
   meta = {
+    mainProgram = "corundum-skel";
     description = "Tool and libraries for maintaining Ruby gems";
     homepage = "https://github.com/nyarly/corundum";
     license = lib.licenses.mit;
