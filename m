From: "Dario Bertini" <dario.bertini@nccgroup.trust>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add pywinrm metadata
Date: Mon, 15 Jun 2015 18:37:58 +0000
Message-ID: <8349.patch.32616ae02862@nixpkgs.nixlore.dev>
In-Reply-To: <8349@nixpkgs.nixlore.dev>
References: <8349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8349/commits/32616ae028627dbe12eca4a5199f51a4df0c8a90
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36cf8cefc483..8a34d67df115 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10604,6 +10604,12 @@ let
     };
 
     propagatedBuildInputs = with self; [ xmltodict isodate ];
+
+    meta = {
+      homepage = "http://github.com/diyan/pywinrm/";
+      description = "Python library for Windows Remote Management";
+      license = licenses.mit;
+    };
   });
 
 
