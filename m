From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] mycli: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:41 +0000
Message-ID: <603980.patch.1be69cfd6f46@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/1be69cfd6f465a21df52e83c4c1804e28d983b5d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/my/mycli/package.nix b/pkgs/by-name/my/mycli/package.nix
index 1259a869559b..59ae56a13021 100644
--- a/pkgs/by-name/my/mycli/package.nix
+++ b/pkgs/by-name/my/mycli/package.nix
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "pygments"
     "pycryptodomex"
     "pymysql"
+    "rapidfuzz"
     "wcwidth"
     "sqlglot"
     "sqlglotc"
