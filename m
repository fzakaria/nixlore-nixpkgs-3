From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktxp: 2.1.1 -> 2.2.0
Date: Mon, 21 Dec 2026 08:21:15 +0000
Message-ID: <605381.patch.28cf5f0508af@nixpkgs.nixlore.dev>
In-Reply-To: <605381@nixpkgs.nixlore.dev>
References: <605381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605381/commits/28cf5f0508aff9a13d9f97aaf057002850155667
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 226400b3b040..b109c8666cdf 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -5,7 +5,7 @@
   writableTmpDirAsHomeHook,
 }:
 let
-  version = "2.1.1";
+  version = "2.2.0";
 in
 python3Packages.buildPythonApplication {
   pname = "mktxp";
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication {
     owner = "akpw";
     repo = "mktxp";
     tag = "v${version}";
-    hash = "sha256-hPmDT7+ywaayib2+/Ymfz44XDY3FcQ/6C3gQ8W8POzA=";
+    hash = "sha256-HpgxA8TZOykfe/RvFR+9iXPHwHDFW8oV38njQVMLpuA=";
   };
 
   build-system = with python3Packages; [ setuptools ];
