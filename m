From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alerta-server: 9.1.0 -> 9.4.0
Date: Thu, 31 Dec 2026 19:30:28 +0000
Message-ID: <609927.patch.284b02bef6ec@nixpkgs.nixlore.dev>
In-Reply-To: <609927@nixpkgs.nixlore.dev>
References: <609927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609927/commits/284b02bef6ec6dc98ccbc46066c02623011a1f15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alerta-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alerta-server/package.nix b/pkgs/by-name/al/alerta-server/package.nix
index d57eb6c89a3f..e198f42885c9 100644
--- a/pkgs/by-name/al/alerta-server/package.nix
+++ b/pkgs/by-name/al/alerta-server/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "alerta-server";
-  version = "9.1.0";
+  version = "9.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alerta";
     repo = "alerta";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w+DSMWrutn/8WOwIYtxFrIZ7VN5/w6jPPYhKMr+/rb4=";
+    hash = "sha256-KQQZ9ryILV4OYjVZg7c4vMEdRxYen/csIAVFN94q1rw=";
   };
 
   build-system = [ python3.pkgs.setuptools_80 ];
