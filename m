From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/57] canaille: 0.4.5 -> 0.4.6
Date: Sat, 26 Dec 2026 21:42:02 +0000
Message-ID: <607782.patch.7e67b08243b7@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/7e67b08243b79e8a90f094668bde2a6d8d2265fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/yaal/canaille/-/compare/0.4.5...0.4.6

Changelog: https://gitlab.com/yaal/canaille/-/blob/0.4.6/CHANGES.rst
(cherry picked from commit d3e6e4439d5c0e799f19bc95ba088fc41878eaa8)
---
 pkgs/by-name/ca/canaille/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index 52cba5ce6013..486ffa840a80 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -16,12 +16,12 @@ let
       wtforms = prev.wtforms_3_3;
     };
   };
-  version = "0.4.5";
+  version = "0.4.6";
   src = fetchFromGitLab {
     owner = "yaal";
     repo = "canaille";
     tag = version;
-    hash = "sha256-ovCd0hb7BFWfPsrU2MZAvfHxtDhNV7q6Tk4PvYhctok=";
+    hash = "sha256-bd7mjXCf2ZBRZFQD/Pts4VMX6zaiWLtilg3QHa6OPao=";
   };
   # Canaille uses it's own build hook to fetch NPM dependencies,
   # so we just use that instead of fetchNpmDeps
