From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: add Profpatsch to various paths
Date: Wed, 06 Sep 2017 23:12:29 +0000
Message-ID: <29061.patch.db7b5f3425ba@nixpkgs.nixlore.dev>
In-Reply-To: <29061@nixpkgs.nixlore.dev>
References: <29061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29061/commits/db7b5f3425ba6f1b88cbf335099e9c874cdae899
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index d77f064ed552..2341577476d2 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -7,15 +7,26 @@
 # For documentation on this file, see https://help.github.com/articles/about-codeowners/
 # Mentioned users will get code review requests.
 
+# Boostraping and core infra
+pkgs/stdenv/	@Ericson2314
+pkgs/build-support/cc-wrapper/	@Ericson2314
+
+# Libraries
+lib/  @Profpatsch
+
+# Build-Support
+pkgs/build-support  @Profpatsch
+
 # Python-related code and docs
 pkgs/top-level/python-packages.nix	@FRidh
 pkgs/development/interpreters/python/*	@FRidh
 pkgs/development/python-modules/*	@FRidh
 doc/languages-frameworks/python.md	@FRidh
 
-# Boostraping and core infra
-pkgs/stdenv/	@Ericson2314
-pkgs/build-support/cc-wrapper/	@Ericson2314
+# Haskell
+pkgs/development/haskell-modules/default.nix  @Profpatsch
+pkgs/development/haskell-modules/generic-builder.nix  @Profpatsch
+pkgs/development/haskell-modules/hoogle.nix  @Profpatsch
 
 # Darwin-related
 pkgs/stdenv/darwin/*	@copumpkin @LnL7
