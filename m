From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] scantpaper: take over maintainership
Date: Sun, 15 Nov 2026 04:45:23 +0000
Message-ID: <588469.patch.8976cd83b986@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/8976cd83b9868620a4c20a90adeebee19cfcfdef
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @pacien here:
<https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-7053301488>
---
 pkgs/by-name/sc/scantpaper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index a4cafc855529..dc1f8e17aff5 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -146,7 +146,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "GUI to produce PDFs or DjVus from scanned documents";
     homepage = "https://github.com/carygravel/scantpaper";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ euxane ];
+    maintainers = with lib.maintainers; [ jfly ];
     platforms = lib.platforms.linux;
     mainProgram = "scantpaper";
   };
