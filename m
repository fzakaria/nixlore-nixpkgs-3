From: "Tristin Stagg" <tristinstagg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix(agent-shell-py): bump to 0.6.0
Date: Thu, 19 Nov 2026 17:31:05 +0000
Message-ID: <590529.patch.d7dec4c96b65@nixpkgs.nixlore.dev>
In-Reply-To: <590529@nixpkgs.nixlore.dev>
References: <590529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590529/commits/d7dec4c96b6598e4add2ef468bf267fb5d6cb714
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agent-shell-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agent-shell-py/default.nix b/pkgs/development/python-modules/agent-shell-py/default.nix
index 772fb278aad3..40c741b77692 100644
--- a/pkgs/development/python-modules/agent-shell-py/default.nix
+++ b/pkgs/development/python-modules/agent-shell-py/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agent-shell-py";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
 
   # Upstream declares requires-python >=3.12, and nixpkgs does not enforce that
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "agent_shell_py";
     inherit (finalAttrs) version;
-    hash = "sha256-CMWiTCInGCtwHJwHKz7SQWSqyfaYmmDdbxEGKn3H9ew=";
+    hash = "sha256-h5+GFWfcMUz5o2YRtVLL0uiL855FJK5OhvhKs1/3jI4=";
   };
 
   # The sdist carries no .git and hatch-vcs resolves the version from git
