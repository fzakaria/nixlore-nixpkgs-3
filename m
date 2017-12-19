From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: Add me, @Ericson2314, to a few things
Date: Tue, 19 Dec 2017 00:02:21 +0000
Message-ID: <32827.patch.cada00bc4982@nixpkgs.nixlore.dev>
In-Reply-To: <32827@nixpkgs.nixlore.dev>
References: <32827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32827/commits/cada00bc4982a5aee8c8f7ffe984305789d89422
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index c5dc9d910c53..2405f7d4efa9 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -10,18 +10,19 @@
 # This file
 /.github/CODEOWNERS @edolstra
 
-# Boostraping and core infra
-/pkgs/stdenv                    @edolstra
-/pkgs/build-support/cc-wrapper  @edolstra
-
 # Libraries
 /lib                        @edolstra @nbp
+/lib/systems                @edolstra @nbp @ericson2314
 
 # Nixpkgs Internals
-/default.nix                @nbp
-/pkgs/top-level/default.nix @nbp
-/pkgs/top-level/impure.nix  @nbp
-/pkgs/top-level/stage.nix   @nbp
+/default.nix                          @nbp
+/pkgs/top-level/default.nix           @nbp @Ericson2314
+/pkgs/top-level/impure.nix            @nbp @Ericson2314
+/pkgs/top-level/stage.nix             @nbp @Ericson2314
+/pkgs/stdenv                          @edolstra
+/pkgs/build-support/cc-wrapper        @edolstra @Ericson2314
+/pkgs/build-support/bintools-wrapper  @edolstra @Ericson2314
+/pkgs/build-support/setup-hooks       @edolstra @Ericson2314
 
 # NixOS Internals
 /nixos/default.nix          @nbp
