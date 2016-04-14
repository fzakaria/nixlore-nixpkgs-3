From: "Eduardo Gomez" <eduardo.gomez@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pytestdjango: update src to use mirror://pypi/
Date: Thu, 14 Apr 2016 10:05:31 +0000
Message-ID: <14684.patch.1438df56ae05@nixpkgs.nixlore.dev>
In-Reply-To: <14684@nixpkgs.nixlore.dev>
References: <14684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14684/commits/1438df56ae05bb61bba3d0978e401de708adf436
X-GitHub-Login: edugomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8cdda5282d3..9fb2ae720e46 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4202,7 +4202,7 @@ in modules // {
     version = "2.9.1";
 
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/p/pytest-django/${name}.tar.gz";
+      url = "mirror://pypi/p/pytest-django/${name}.tar.gz";
       sha256 = "1mmc7zsz3dlhs6sx4sppkj1vgshabi362r1a8b8wpj1qfximpqcb";
     };
     
