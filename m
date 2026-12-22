From: "Cursor Agent" <cursoragent@cursor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] python3Packages.firedrake-ufl: 2025.3.0 -> 2026.2.1
Date: Tue, 22 Dec 2026 14:24:27 +0000
Message-ID: <605994.patch.b3b996bbf3ca@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/b3b996bbf3caa71b8e1f9046415b6217b73c0652
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142427._WKd_VN6ldxbxA_OJPcnamLX4MHr3Pb3TQXvcKskFZ4@z>

Diff: https://github.com/FEniCS/ufl/compare/2025.3.0...2026.2.1
Changelog: https://github.com/FEniCS/ufl/releases/tag/2026.2.1
Assisted-by: Antigravity (Gemini 4 Neon)
Co-authored-by: qbisicwate <qbisicwate@gmail.com>
---
 pkgs/development/python-modules/firedrake-ufl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/firedrake-ufl/default.nix b/pkgs/development/python-modules/firedrake-ufl/default.nix
index 350a12a09274..da3199a41c4e 100644
--- a/pkgs/development/python-modules/firedrake-ufl/default.nix
+++ b/pkgs/development/python-modules/firedrake-ufl/default.nix
@@ -3,10 +3,10 @@
 }:
 
 fenics-ufl.overrideAttrs (oldAttrs: rec {
-  version = "2025.3.0";
+  version = "2026.2.1";
 
   src = oldAttrs.src.override {
     tag = version;
-    hash = "sha256-BFeVwurTsFNirpjZlgaABzw/cLzWxXwbCHJQBHrLuOY=";
+    hash = "sha256-ewtApx/dJ8K7fRE0+X+nz1twBE4qS+7cfhCOcEDe2LU=";
   };
 })
