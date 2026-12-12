From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] sequoia-git: pin nettle_3
Date: Sat, 12 Dec 2026 15:19:34 +0000
Message-ID: <601400.patch.cfeac25732a8@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/cfeac25732a8ad3d3fbc924b50bdc5a84a290467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151934.juogYYHrtvjsnwI-mjVB--HlQefgKr6atwDYZOqqNdw@z>

---
 pkgs/by-name/se/sequoia-git/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index b86b4e6b35d2..2e1efa681a5e 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   fetchFromGitLab,
   openssl,
-  nettle,
+  nettle_3,
   sqlite,
   pkg-config,
   installShellFiles,
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (final: {
   buildInputs = [
     libgit2
     openssl.dev
-    nettle.dev
+    nettle_3.dev
     sqlite.dev
   ];
 
