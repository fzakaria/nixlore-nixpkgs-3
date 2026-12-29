From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] supervisor: update license URL in comment
Date: Tue, 29 Dec 2026 04:38:03 +0000
Message-ID: <608802.patch.d999fd4b943a@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/d999fd4b943a75866275d81e4f3258a76a575216
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/python-modules/supervisor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/supervisor/default.nix b/pkgs/development/python-modules/supervisor/default.nix
index 2888c3e91171..c5461e898ac2 100644
--- a/pkgs/development/python-modules/supervisor/default.nix
+++ b/pkgs/development/python-modules/supervisor/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage {
     description = "System for controlling process state under UNIX";
     homepage = "https://supervisord.org/";
     changelog = "https://github.com/Supervisor/supervisor/blob/${version}/CHANGES.rst";
-    license = lib.licenses.free; # http://www.repoze.org/LICENSE.txt
+    license = lib.licenses.free; # https://github.com/Supervisor/supervisor/blob/main/LICENSES.txt
     maintainers = with lib.maintainers; [ zimbatm ];
   };
 }
