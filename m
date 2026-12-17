From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stalwart_1.webui: 2.2.0 -> 2.3.1
Date: Thu, 17 Dec 2026 07:58:44 +0000
Message-ID: <603561.patch.424c147d3436@nixpkgs.nixlore.dev>
In-Reply-To: <603561@nixpkgs.nixlore.dev>
References: <603561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603561/commits/424c147d34366114af28c863d666df91e6c96f3f
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/webui/compare/v2.2.0...v2.3.1
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.3.1
---
 pkgs/by-name/st/stalwart_1/webui.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/webui.nix b/pkgs/by-name/st/stalwart_1/webui.nix
index e8bfc3a8472b..1115eadbf2d1 100644
--- a/pkgs/by-name/st/stalwart_1/webui.nix
+++ b/pkgs/by-name/st/stalwart_1/webui.nix
@@ -8,16 +8,16 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "2.2.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UfEFU37BGCzpN8nnGrMebjHPmKIFsiYbZXhzErqb6lE=";
+    hash = "sha256-s/zH/Zw6gSF7A38QFqWSVS26QFt5yVkbcqS/xLqRhxI=";
   };
 
-  npmDepsHash = "sha256-GRWQDcd/5t5oUasnDTaEQ7KMSKZVfcS9mRa4EDc0uAY=";
+  npmDepsHash = "sha256-BvXx90KIli3s3WQ/bFNHxTJjGmE0H5vZjSzUlS+NQFA=";
   __structuredAttrs = true;
 
   env = {
