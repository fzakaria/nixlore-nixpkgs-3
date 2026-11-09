From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedds: 11.1.0 -> 11.1.1
Date: Mon, 09 Nov 2026 16:00:17 +0000
Message-ID: <585545.patch.d4368e67d159@nixpkgs.nixlore.dev>
In-Reply-To: <585545@nixpkgs.nixlore.dev>
References: <585545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585545/commits/d4368e67d159baf8fdf00c9ffdce831f06506d50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109160017.ePT_QlzYRy5CLoZ4STtZdiWvJljalrHzg-C9NhlEJbQ@z>

---
 pkgs/by-name/cy/cyclonedds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclonedds/package.nix b/pkgs/by-name/cy/cyclonedds/package.nix
index 068db6be3357..4b0aa08e10f4 100644
--- a/pkgs/by-name/cy/cyclonedds/package.nix
+++ b/pkgs/by-name/cy/cyclonedds/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cyclonedds";
-  version = "11.1.0";
+  version = "11.1.1";
 
   src = fetchFromGitHub {
     owner = "eclipse-cyclonedds";
     repo = "cyclonedds";
     tag = finalAttrs.version;
-    hash = "sha256-7WfSAO12tKh33q71inmlQkaziiePVW4W+H9JRHZJJ1E=";
+    hash = "sha256-oZdrjAY0JK6xKgoKtZD1z4mrWy0EnFFxJSIpGIpyfYE=";
   };
 
   nativeBuildInputs = [ cmake ];
