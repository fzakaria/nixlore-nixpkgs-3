From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fdroidserver: Add baksa to maintainers
Date: Mon, 21 Dec 2026 21:01:29 +0000
Message-ID: <605711.patch.470dc40d8940@nixpkgs.nixlore.dev>
In-Reply-To: <605711@nixpkgs.nixlore.dev>
References: <605711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605711/commits/470dc40d8940905351380d1d2b17cc67f9614d3e
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221210129.nj1-iLK9Fu7d2caC7ITUwoyta3cHF9flccEeLNhHlxg@z>

---
 pkgs/by-name/fd/fdroidserver/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
index 6337681b4d6b..baf31408a27e 100644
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
