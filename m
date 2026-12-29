From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quassel: 0.14.0-unstable-2026-08-09 -> 0.14.0-unstable-2026-12-29
Date: Tue, 29 Dec 2026 16:50:38 +0000
Message-ID: <609008.patch.43b704f370dd@nixpkgs.nixlore.dev>
In-Reply-To: <609008@nixpkgs.nixlore.dev>
References: <609008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609008/commits/43b704f370dd8b7e844d257c808cd39632917780
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quassel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quassel/package.nix b/pkgs/by-name/qu/quassel/package.nix
index 7386d260aeed..352557170301 100644
--- a/pkgs/by-name/qu/quassel/package.nix
+++ b/pkgs/by-name/qu/quassel/package.nix
@@ -36,13 +36,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "quassel${tag}";
-  version = "0.14.0-unstable-2026-08-09";
+  version = "0.14.0-unstable-2026-12-29";
 
   src = fetchFromGitHub {
     owner = "quassel";
     repo = "quassel";
-    rev = "15e764d9bb836f13283be80c8135936f6a1cac72"; # https://github.com/quassel/quassel/pull/631
-    sha256 = "sha256-Ogf2zv6SKnn+UwQ2meDYTk7axYkWTdnKqUhbJVMUBbo=";
+    rev = "40a9337a59e7787f84d2b87e6cd3ea71dab16869";
+    sha256 = "sha256-fY4dGAA0kIfD1W53rcbqY7sTNWAEqSIse6TAU/X3ChM=";
     # i18n repo
     fetchSubmodules = true;
   };
