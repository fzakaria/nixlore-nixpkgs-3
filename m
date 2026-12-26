From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doitlive: pin to flit-core 3
Date: Sat, 26 Dec 2026 04:14:17 +0000
Message-ID: <607507.patch.4543767419ad@nixpkgs.nixlore.dev>
In-Reply-To: <607507@nixpkgs.nixlore.dev>
References: <607507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607507/commits/4543767419adaafaf64bca04da1fdb6c9f0c8733
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/do/doitlive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doitlive/package.nix b/pkgs/by-name/do/doitlive/package.nix
index 92ef3fc9a517..79161cc63536 100644
--- a/pkgs/by-name/do/doitlive/package.nix
+++ b/pkgs/by-name/do/doitlive/package.nix
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail /bin/bash ${lib.getExe bash}
   '';
 
-  build-system = with python3Packages; [ flit-core ];
+  build-system = with python3Packages; [ flit-core_3 ];
 
   dependencies = with python3Packages; [
     click
