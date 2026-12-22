From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mnemosyne: Remove meta.homepage (suspended site)
Date: Tue, 22 Dec 2026 03:54:49 +0000
Message-ID: <605842.patch.335ad7e980b9@nixpkgs.nixlore.dev>
In-Reply-To: <605842@nixpkgs.nixlore.dev>
References: <605842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605842/commits/335ad7e980b964a7a3f5b9dee098a41ff59638f5
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mnemosyne-proj.org/ currently says:
> THIS SITE IS SUSPENDED
> The hosting account for mnemosyne-proj.org has been suspended.
---
 pkgs/by-name/mn/mnemosyne/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mn/mnemosyne/package.nix b/pkgs/by-name/mn/mnemosyne/package.nix
index f0c5a833b29f..741fd2cbd618 100644
--- a/pkgs/by-name/mn/mnemosyne/package.nix
+++ b/pkgs/by-name/mn/mnemosyne/package.nix
@@ -51,7 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   meta = {
-    homepage = "https://mnemosyne-proj.org/";
     description = "Spaced-repetition software";
     mainProgram = "mnemosyne";
     longDescription = ''
