From: "Elijah Caine" <elijahcainemv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ct: Add ElijahCaine to maintainers.
Date: Wed, 19 Jul 2017 05:10:31 +0000
Message-ID: <27486.patch.dda2b32c127c@nixpkgs.nixlore.dev>
In-Reply-To: <27486@nixpkgs.nixlore.dev>
References: <27486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27486/commits/dda2b32c127c141233aa262dba7985893e8e9665
X-GitHub-Login: pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ct/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ct/default.nix b/pkgs/development/tools/ct/default.nix
index 004903dfa93c..ba08179341e7 100644
--- a/pkgs/development/tools/ct/default.nix
+++ b/pkgs/development/tools/ct/default.nix
@@ -28,7 +28,7 @@ buildGoPackage rec {
     description = "Convert a Container Linux Config into Ignition";
     license = licenses.asl20;
     homepage = https://github.com/coreos/container-linux-config-transpiler;
-    maintainers = with maintainers; [offline];
+    maintainers = with maintainers; [ElijahCaine];
     platforms = with platforms; unix;
   };
 }
