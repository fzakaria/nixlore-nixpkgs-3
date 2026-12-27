From: "Hieronim" <56017121+Hier0nim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenovo-legion: fix Python metadata check by matching pname to legion_linux
Date: Sun, 27 Dec 2026 21:09:05 +0000
Message-ID: <608220.patch.1c0c50518e77@nixpkgs.nixlore.dev>
In-Reply-To: <608220@nixpkgs.nixlore.dev>
References: <608220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608220/commits/1c0c50518e77c844567a0e056c676231bd0854fb
X-GitHub-Login: Hier0nim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/le/lenovo-legion/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lenovo-legion/package.nix b/pkgs/by-name/le/lenovo-legion/package.nix
index b9e71ede8d8b..37e5155fec61 100644
--- a/pkgs/by-name/le/lenovo-legion/package.nix
+++ b/pkgs/by-name/le/lenovo-legion/package.nix
@@ -8,7 +8,7 @@
 }:
 
 python3.pkgs.buildPythonApplication rec {
-  pname = "lenovo-legion-app";
+  pname = "legion-linux";
   version = "0.1.4-unstable-2026-10-24";
   pyproject = true;
 
