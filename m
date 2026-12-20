From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patroni: 4.1.5 -> 5.0.0
Date: Sun, 20 Dec 2026 07:21:13 +0000
Message-ID: <604958.patch.03bd56dc36b7@nixpkgs.nixlore.dev>
In-Reply-To: <604958@nixpkgs.nixlore.dev>
References: <604958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604958/commits/03bd56dc36b7fdbdf7e0849f3e584bb7fb17f4ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/patroni/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/patroni/package.nix b/pkgs/by-name/pa/patroni/package.nix
index d8c904112fb5..c197bbfd0610 100644
--- a/pkgs/by-name/pa/patroni/package.nix
+++ b/pkgs/by-name/pa/patroni/package.nix
@@ -23,14 +23,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "patroni";
-  version = "4.1.5";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patroni";
     repo = "patroni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tb5FkGfZJdNZKybWJjpZ327sFcnXiqF3UdbUj0i1oc8=";
+    hash = "sha256-4qxbo2cfvhYuOlqNmfjcYBIcVEUeVK2E9xGu4T2Eenc=";
   };
 
   build-system = with python3Packages; [ setuptools ];
