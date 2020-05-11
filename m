From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyp: 0.2.1 -> 1.0.0
Date: Mon, 11 May 2020 15:21:45 +0000
Message-ID: <87605.patch.9d481377c1cd@nixpkgs.nixlore.dev>
In-Reply-To: <87605@nixpkgs.nixlore.dev>
References: <87605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87605/commits/9d481377c1cdec7f03b4817704188d7c6e58a75a
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pyp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pyp/default.nix b/pkgs/development/tools/pyp/default.nix
index e7e29b80b4b8..67cb89e879c0 100644
--- a/pkgs/development/tools/pyp/default.nix
+++ b/pkgs/development/tools/pyp/default.nix
@@ -7,13 +7,13 @@ with python3Packages;
 
 buildPythonApplication rec {
   pname = "pyp";
-  version = "0.2.1";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "hauntsaninja";
     repo = "${pname}";
     rev = "v${version}";
-    sha256 = "1p2mqkgqh138vkry0rc4d65ksffypsqlbza1dzc9h2prrx8dbysw";
+    sha256 = "sha256-9eHmSdTOhZSAdCVIuomP/fyknrA3PWo6eI28A8/xZyY=";
   };
 
   buildInputs = [ astunparse ];
