From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lefthook: 2.2.4 -> 2.3.3
Date: Mon, 14 Dec 2026 19:09:18 +0000
Message-ID: <602431.patch.5cafed7d78a6@nixpkgs.nixlore.dev>
In-Reply-To: <602431@nixpkgs.nixlore.dev>
References: <602431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602431/commits/5cafed7d78a6ec19554d159362a302bd83ff29ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lefthook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lefthook/package.nix b/pkgs/by-name/le/lefthook/package.nix
index 0b166a8acd88..36741d644759 100644
--- a/pkgs/by-name/le/lefthook/package.nix
+++ b/pkgs/by-name/le/lefthook/package.nix
@@ -8,16 +8,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "lefthook";
-  version = "2.2.4";
+  version = "2.3.3";
 
   src = fetchFromGitHub {
     owner = "evilmartians";
     repo = "lefthook";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-r/dtLo6m9dRyPoW89OY6NozxEBpDeYi12W/jeOAo25E=";
+    hash = "sha256-hJ6nddppHG3KEyBHrZXCXUa1fNvOB27e3/+HjowsMB8=";
   };
 
-  vendorHash = "sha256-lDcj2IxAN26+KFLyCinfqvdIr96X9OBU7UsRdf6mQ7w=";
+  vendorHash = "sha256-lx70OAFPeZrVrpg2WNRJUgy56zYAt4ZcpsNbQq7+/Qk=";
 
   nativeBuildInputs = [ installShellFiles ];
 
