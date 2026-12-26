From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pretalx: relax qrcode dep
Date: Sat, 26 Dec 2026 15:27:48 +0000
Message-ID: <607676.patch.ed5efb2da313@nixpkgs.nixlore.dev>
In-Reply-To: <607676@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676/commits/ed5efb2da31347c991092618455236000d1bec51
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretalx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 672e5194e63f..0d471535bc72 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -89,6 +89,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "pillow"
     "publicsuffixlist"
     "python-dateutil"
+    "qrcode"
     "redis"
     "reportlab"
     "requests"
