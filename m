From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waagent: fix build
Date: Mon, 28 Dec 2026 15:41:14 +0000
Message-ID: <608544.patch.ceb6403d2e3a@nixpkgs.nixlore.dev>
In-Reply-To: <608544@nixpkgs.nixlore.dev>
References: <608544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608544/commits/ceb6403d2e3a156a7b69d136938d2ca12e6ac9c4
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Oh My Pi (Claude Opus 5.6)
---
 pkgs/by-name/wa/waagent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
index 90e97552a005..6902f2c49e91 100644
--- a/pkgs/by-name/wa/waagent/package.nix
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -14,7 +14,7 @@ let
 
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
-  pname = "waagent";
+  pname = "walinuxagent";
   version = "2.16.0.2";
   pyproject = true;
 
