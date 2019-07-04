From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] Remove gcc-unwrapped from arguments
Date: Thu, 04 Jul 2019 22:53:42 +0000
Message-ID: <64319.patch.e42b3f8cc336@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/e42b3f8cc336dcbc74fc0b195f8a4aa74b6c2993
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 13f2bafdef06..e5c01464758b 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -8,7 +8,6 @@
 , makeWrapper
 , runCommand
 , llvmPackages_5
-, gcc-unwrapped
 , glibc
 }:
 
