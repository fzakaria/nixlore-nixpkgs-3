From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] source2viewer-cli: remove unused nix-update-script
Date: Sun, 20 Dec 2026 07:29:25 +0000
Message-ID: <604962.patch.27f464673d6c@nixpkgs.nixlore.dev>
In-Reply-To: <604962@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962/commits/27f464673d6c5d15c84f63dfe03767e385618214
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/so/source2viewer-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/so/source2viewer-cli/package.nix b/pkgs/by-name/so/source2viewer-cli/package.nix
index 713ca2dd590c..78c44ce45ee2 100644
--- a/pkgs/by-name/so/source2viewer-cli/package.nix
+++ b/pkgs/by-name/so/source2viewer-cli/package.nix
@@ -3,7 +3,6 @@
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
-  nix-update-script,
 }:
 
 buildDotnetModule (finalAttrs: {
