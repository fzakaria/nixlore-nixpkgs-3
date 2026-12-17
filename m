From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-12-11 -> 2026-12-16
Date: Thu, 17 Dec 2026 08:02:14 +0000
Message-ID: <603562.patch.750c93f588c8@nixpkgs.nixlore.dev>
In-Reply-To: <603562@nixpkgs.nixlore.dev>
References: <603562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603562/commits/750c93f588c84d6a5541ca282439488534e3cc26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-12-11...2026-12-16
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 5c8eb46bc063..41186620850b 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-12-11";
+  version = "2026-12-16";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-mY66Z2rRtWGdA85PUbXzNJhh7UhZoy9D2vkybKcZadQ=";
+    hash = "sha256-tthaRWVqNwP46qAkW2kMGO4VnJo9Ulo86q+Wk7u79MA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
