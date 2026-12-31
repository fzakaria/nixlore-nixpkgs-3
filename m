From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whichllm: 0.6.10 -> 0.6.12
Date: Thu, 31 Dec 2026 23:03:14 +0000
Message-ID: <609976.patch.d831fae501ef@nixpkgs.nixlore.dev>
In-Reply-To: <609976@nixpkgs.nixlore.dev>
References: <609976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609976/commits/d831fae501efe7afe4ec2ba8e5ed1c5590215123
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231230314.-slSDdM22yFpcpsXpB6SfVmRoPPp_uO8U2KMnPz1FFU@z>

---
 pkgs/by-name/wh/whichllm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whichllm/package.nix b/pkgs/by-name/wh/whichllm/package.nix
index 73a52af6625e..33abe5ba34fd 100644
--- a/pkgs/by-name/wh/whichllm/package.nix
+++ b/pkgs/by-name/wh/whichllm/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whichllm";
-  version = "0.6.10";
+  version = "0.6.12";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "Andyyyy64";
     repo = "whichllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kw0tLvNx/KGJxqTCgnnCWVthfURqbSNlkuZIuR8acs4=";
+    hash = "sha256-H6EU3FBgr2d9Sa+zfzvT6AsbTAFSQYKy2D+gF/lzXBo=";
   };
 
   build-system = with python3Packages; [ hatchling ];
