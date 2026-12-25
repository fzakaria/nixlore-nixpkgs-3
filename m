From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: relax urllib3 constraint
Date: Fri, 25 Dec 2026 12:49:41 +0000
Message-ID: <607204.patch.63c3eee45c85@nixpkgs.nixlore.dev>
In-Reply-To: <607204@nixpkgs.nixlore.dev>
References: <607204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607204/commits/63c3eee45c85d408cd49ab7b5288870c2d96fb50
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 783768d5464f..672e5194e63f 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -93,6 +93,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "reportlab"
     "requests"
     "rules"
+    "urllib3"
     "whitenoise"
   ];
 
