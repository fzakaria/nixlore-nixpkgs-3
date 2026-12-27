From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] scantpaper: take over maintainership
Date: Sun, 27 Dec 2026 08:58:37 +0000
Message-ID: <607963.patch.922a0203d998@nixpkgs.nixlore.dev>
In-Reply-To: <607963@nixpkgs.nixlore.dev>
References: <607963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607963/commits/922a0203d998ae501086475b0d321edae87ef29b
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @pacien here:
<https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-7053301488>

(cherry picked from commit 8976cd83b9868620a4c20a90adeebee19cfcfdef)
---
 pkgs/by-name/sc/scantpaper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 019b4fba8234..a2f7c1e18708 100644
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
