From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skoda-public-api: 1.5.0 -> 1.6.0
Date: Tue, 15 Dec 2026 05:38:23 +0000
Message-ID: <602639.patch.03ecf300726a@nixpkgs.nixlore.dev>
In-Reply-To: <602639@nixpkgs.nixlore.dev>
References: <602639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602639/commits/03ecf300726a49c0f906bdfe7fdec4dd18445beb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skoda-public-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skoda-public-api/default.nix b/pkgs/development/python-modules/skoda-public-api/default.nix
index 16314335fb75..f4764c343653 100644
--- a/pkgs/development/python-modules/skoda-public-api/default.nix
+++ b/pkgs/development/python-modules/skoda-public-api/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "skoda-public-api";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mobility-lab-vsb";
     repo = "skoda-public-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DHK9XgJrp6Z5l3efgiFa0UiKj7YNOA+2pyemNKqXnqQ=";
+    hash = "sha256-RJDYAyKr42FJ/ZVVOXzukaNHHJPwXtzI20AxU1Jyskg=";
   };
 
   build-system = [ setuptools ];
