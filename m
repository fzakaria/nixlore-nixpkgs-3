From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.cattrs: 26.1.0 -> 26.2.1
Date: Sun, 08 Nov 2026 22:59:52 +0000
Message-ID: <585167.patch.05366a18517d@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/05366a18517d8ad14bec8bc7195ad035f135d3e5
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108225952.5d0P_hLCywp51LVam4zAm-gQ8K1E_Hn3uRfl2SVhHxM@z>

Diff: https://github.com/python-attrs/cattrs/compare/v26.1.0...v26.2.1

Changelog: https://github.com/python-attrs/cattrs/blob/v26.2.1/HISTORY.md
---
 pkgs/development/python-modules/cattrs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index d09d5c06b954..a7bc6756c700 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   pname = "cattrs";
   version = "26.2.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "python-attrs";
