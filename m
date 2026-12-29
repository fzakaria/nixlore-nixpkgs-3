From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/35] taskjuggler: add meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:13 +0000
Message-ID: <608806.patch.660d61987618@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/660d61987618cdc050e527ff06fd1ffcf6cff015
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ta/taskjuggler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/taskjuggler/package.nix b/pkgs/by-name/ta/taskjuggler/package.nix
index 76577e5097dc..754acc058b1f 100644
--- a/pkgs/by-name/ta/taskjuggler/package.nix
+++ b/pkgs/by-name/ta/taskjuggler/package.nix
@@ -24,6 +24,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "taskjuggler";
 
   meta = {
+    mainProgram = "tj3";
     description = "Modern and powerful project management tool";
     homepage = "https://taskjuggler.org/";
     license = lib.licenses.gpl2;
