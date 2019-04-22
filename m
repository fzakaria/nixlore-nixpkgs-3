From: "Daniel Garzon" <d3@digitalasset.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pipenv: add virualenv to propagatedBuildInputs.
Date: Mon, 22 Apr 2019 20:08:16 +0000
Message-ID: <60045.patch.5e8458275be3@nixpkgs.nixlore.dev>
In-Reply-To: <60045@nixpkgs.nixlore.dev>
References: <60045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60045/commits/5e8458275be3e915fa3e723e85759bd3ca07169a
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 8083151ef81f..c182c770306a 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -18,6 +18,7 @@ buildPythonApplication rec {
     pew
     pip
     requests
+    virtualenv
   ];
 
   doCheck = false;
