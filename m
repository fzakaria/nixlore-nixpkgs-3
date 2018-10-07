From: "joncojonathan" <joncojonathan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gramps: add joncojonathan to package maintainers
Date: Sun, 07 Oct 2018 16:48:47 +0000
Message-ID: <48010.patch.2b93aed3ccfd@nixpkgs.nixlore.dev>
In-Reply-To: <48010@nixpkgs.nixlore.dev>
References: <48010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48010/commits/2b93aed3ccfddc1516d5d8be35ff171f5fbcd181
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gramps/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
index dd8cdef4df1a..413679afd219 100644
--- a/pkgs/applications/misc/gramps/default.nix
+++ b/pkgs/applications/misc/gramps/default.nix
@@ -60,5 +60,6 @@ in buildPythonApplication rec {
     description = "Genealogy software";
     homepage = https://gramps-project.org;
     license = licenses.gpl2;
+    maintainers = with maintainers; [ joncojonathan ];
   };
 }
