From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] Add runCommandNoCC to arguments
Date: Thu, 04 Jul 2019 22:53:50 +0000
Message-ID: <64319.patch.3ee724617894@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/3ee7246178945aa9f46ff9ebf48a04f89dbb3ef3
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index e80c772962d1..982ce2e25ca5 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -7,6 +7,7 @@
 , fetchgit
 , makeWrapper
 , runCommand
+, runCommandNoCC
 , llvmPackages_5
 , glibc
 }:
