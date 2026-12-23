From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.histoprint: 2.7.1 -> 2.7.2
Date: Wed, 23 Dec 2026 09:50:41 +0000
Message-ID: <606333.patch.3de7b8b42454@nixpkgs.nixlore.dev>
In-Reply-To: <606333@nixpkgs.nixlore.dev>
References: <606333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606333/commits/3de7b8b42454a577dd797f293ac75ef676b58450
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/histoprint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/histoprint/default.nix b/pkgs/development/python-modules/histoprint/default.nix
index 7c4c9afd40a9..116820717047 100644
--- a/pkgs/development/python-modules/histoprint/default.nix
+++ b/pkgs/development/python-modules/histoprint/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "histoprint";
-  version = "2.7.1";
+  version = "2.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "histoprint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yYPFGFrw4JV5Abu2kbNcwsnVtCNvnqhCl4cbX95wzQ8=";
+    hash = "sha256-uqpx0mUGXfSvFYsJHZof/aT8JdhivXqht5TJIDVR1Hc=";
   };
 
   build-system = [
