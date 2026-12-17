From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] paperless-ngx: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:36 +0000
Message-ID: <603980.patch.f1e32a2cd273@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/f1e32a2cd273acca9bcf0c84288581143a0f225e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223636.CKjJ2PlF5lWjtkuF1_S88RJC_3kKwlhvs9Tvdi4Nc8c@z>

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 0cce51884d1f..aa07f50a9202 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -94,6 +94,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "filelock"
     "imap-tools"
     "ocrmypdf"
+    "rapidfuzz"
   ];
 
   dependencies =
