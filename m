From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediameter: 2.0.1-unstable-2026-12-16 -> 2.0.1-unstable-2027-01-02
Date: Sat, 02 Jan 2027 09:59:20 +0000
Message-ID: <610500.patch.097269ad8760@nixpkgs.nixlore.dev>
In-Reply-To: <610500@nixpkgs.nixlore.dev>
References: <610500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610500/commits/097269ad87606567bab1fee8d5de6c9a38b6cf1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freediameter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
index 5ec99d5c0aaa..b2246bc33d01 100644
--- a/pkgs/by-name/fr/freediameter/package.nix
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "freediameter";
-  version = "2.0.1-unstable-2026-12-16";
+  version = "2.0.1-unstable-2027-01-02";
 
   src = fetchFromGitHub {
     owner = "freeDiameter";
     repo = "freeDiameter";
-    rev = "0014585ccca74dd59a8adeff885b23e9ed5ded71";
-    hash = "sha256-UrOjd1X/DKxi7zKwMkfzNNeRu7Ab663AggCC87rIPBc=";
+    rev = "0dd1627a947469a002e5d7e1c1389bd7758f4095";
+    hash = "sha256-ZDpeQo9I9SrUHhG2EmBXuJhqG03783b886r/OyBP7jE=";
   };
 
   strictDeps = true;
