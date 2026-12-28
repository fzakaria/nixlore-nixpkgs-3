From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alerta: 8.5.3 -> 8.6.0
Date: Mon, 28 Dec 2026 19:41:37 +0000
Message-ID: <608630.patch.209dc80fa268@nixpkgs.nixlore.dev>
In-Reply-To: <608630@nixpkgs.nixlore.dev>
References: <608630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608630/commits/209dc80fa268e5f17e61d9d709a2a0c1dc13943c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alerta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alerta/package.nix b/pkgs/by-name/al/alerta/package.nix
index 614e86eed3f1..9c5daa38cf7f 100644
--- a/pkgs/by-name/al/alerta/package.nix
+++ b/pkgs/by-name/al/alerta/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "alerta";
-  version = "8.5.3";
+  version = "8.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alerta";
     repo = "python-alerta-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6J5BL+Tn3VoDq+K2jEGiqjd9k73qnsw2ctAIc/MrJLQ=";
+    hash = "sha256-QVe09K6DetGQQAThe/K6gmFKEFX1/FUTThrLjvdq72o=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
