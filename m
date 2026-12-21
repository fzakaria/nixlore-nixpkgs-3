From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdroidserver: Add baksa to maintainers
Date: Mon, 21 Dec 2026 21:01:29 +0000
Message-ID: <605711.patch.40dbb0996146@nixpkgs.nixlore.dev>
In-Reply-To: <605711@nixpkgs.nixlore.dev>
References: <605711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605711/commits/40dbb0996146398b18e781b7014c26a3eb088961
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdroidserver/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index 212c3b7c37ff..94a8e67a8c71 100644
--- a/pkgs/by-name/fd/fdroidserver/package.nix
+++ b/pkgs/by-name/fd/fdroidserver/package.nix
@@ -121,6 +121,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       linsui
       jugendhacker
+      baksa
     ];
     mainProgram = "fdroid";
   };
