From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] bitwarden-directory-connector{,-cli}: add anish as maintainer
Date: Tue, 29 Dec 2026 09:56:40 +0000
Message-ID: <608865.patch.51795eb3bca0@nixpkgs.nixlore.dev>
In-Reply-To: <608865@nixpkgs.nixlore.dev>
References: <608865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608865/commits/51795eb3bca0c0ffdc4dc82806805e1d0a4ab87d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229095640.vh4jRj2IFdE7LMlrRDF6LxRCcUV8da6pImH2AkZUSmg@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/bi/bitwarden-directory-connector/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
index 4580e83a6ddb..99f037ce88d2 100644
--- a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
+++ b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
@@ -153,6 +153,7 @@ buildNpmPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       Silver-Golden
       SuperSandro2000
+      anish
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = finalAttrs.pname;
