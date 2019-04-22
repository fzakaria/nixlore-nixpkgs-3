From: "Daniel Garzon" <d3@digitalasset.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pipenv: remove pew from propagatedBuildInputs.
Date: Mon, 22 Apr 2019 20:08:18 +0000
Message-ID: <60045.patch.8a096becba2f@nixpkgs.nixlore.dev>
In-Reply-To: <60045@nixpkgs.nixlore.dev>
References: <60045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60045/commits/8a096becba2f1754029532ddcccf594d7f5787d8
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pipenv/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/pipenv/default.nix b/pkgs/development/tools/pipenv/default.nix
index 8b863918aec4..f51ce6fcfaba 100644
--- a/pkgs/development/tools/pipenv/default.nix
+++ b/pkgs/development/tools/pipenv/default.nix
@@ -15,7 +15,6 @@ buildPythonApplication rec {
     flake8
     invoke
     parver
-    pew
     pip
     requests
     virtualenv
