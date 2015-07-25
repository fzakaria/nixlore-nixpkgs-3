From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] django: bump default "django" to 1.8, after all it is supposed to be the "LTS" release now
Date: Sat, 25 Jul 2015 15:58:52 +0000
Message-ID: <8986.patch.8bfc0b4bf38d@nixpkgs.nixlore.dev>
In-Reply-To: <8986@nixpkgs.nixlore.dev>
References: <8986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8986/commits/8bfc0b4bf38dd25b6eb89e1315354990699eef4b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d8e028837383..e9ced210b0c5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5342,7 +5342,7 @@ let
     };
   };
 
-  django = self.django_1_7;
+  django = self.django_1_8;
 
   django_1_8 = buildPythonPackage rec {
     name = "Django-${version}";
