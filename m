From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] protocol: fix version date
Date: Thu, 21 May 2026 14:28:35 +0000
Message-ID: <522675.patch.2a144fc8c210@nixpkgs.nixlore.dev>
In-Reply-To: <522675@nixpkgs.nixlore.dev>
References: <522675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522675/commits/2a144fc8c210da13b6f2ecd1cfce176241b2ba65
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/luismartingarcia/protocol/commit/4e8326ea6c2d288be5464c3a7d9398df468c0ada was made at 2019-05-28
---
 pkgs/by-name/pr/protocol/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/protocol/package.nix b/pkgs/by-name/pr/protocol/package.nix
index af25af72ae84..94572ff2ea6b 100644
--- a/pkgs/by-name/pr/protocol/package.nix
+++ b/pkgs/by-name/pr/protocol/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "protocol";
-  version = "0-unstable-2019-03-28";
+  version = "0-unstable-2019-05-28";
   pyproject = true;
 
   src = fetchFromGitHub {
