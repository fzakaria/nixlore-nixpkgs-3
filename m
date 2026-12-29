From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wip
Date: Tue, 29 Dec 2026 14:39:20 +0000
Message-ID: <608952.patch.69031845d313@nixpkgs.nixlore.dev>
In-Reply-To: <608952@nixpkgs.nixlore.dev>
References: <608952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608952/commits/69031845d313ba247ba035a7d9a688415315af86
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229143920.ClG1CIMbYRK7LUscevAbbdK6i4lt-ycswmlPYsQIGRM@z>

---
 pkgs/development/python-modules/dask-awkward/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index ddfdb0ae516c..bd6797f1f000 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -90,6 +90,6 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ veprbl ];
     # dask-awkward is incompatible with recent dask versions.
     # See https://github.com/dask-contrib/dask-awkward/pull/582 for context.
-    broken = lib.versionAtLeast dask.version "2025.4.0";
+    # broken = lib.versionAtLeast dask.version "2025.4.0";
   };
 })
