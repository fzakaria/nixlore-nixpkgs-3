From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] handbrake: add antonkesy to maintainers
Date: Mon, 28 Dec 2026 14:59:59 +0000
Message-ID: <608525.patch.e3675caf1b73@nixpkgs.nixlore.dev>
In-Reply-To: <608525@nixpkgs.nixlore.dev>
References: <608525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608525/commits/e3675caf1b73f502eb037889464d32814a83658b
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index 86fd99e5e9b5..19f071c8d879 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -384,6 +384,7 @@ let
       license = lib.licenses.gpl2Only;
       maintainers = with lib.maintainers; [
         Anton-Latukha
+        antonkesy
         wmertens
       ];
       mainProgram = "HandBrakeCLI";
