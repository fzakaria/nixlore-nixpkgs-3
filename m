From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdelibs: vulnix: patch name is CVE number
Date: Wed, 02 Oct 2019 21:53:17 +0000
Message-ID: <70288.patch.665e67171739@nixpkgs.nixlore.dev>
In-Reply-To: <70288@nixpkgs.nixlore.dev>
References: <70288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70288/commits/665e67171739cf1d22abbe4675486b9032a37daf
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykde4/kdelibs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pykde4/kdelibs.nix b/pkgs/development/python-modules/pykde4/kdelibs.nix
index afca93de54f9..c7697e00b44b 100644
--- a/pkgs/development/python-modules/pykde4/kdelibs.nix
+++ b/pkgs/development/python-modules/pykde4/kdelibs.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       url = "https://cgit.kde.org/kdelibs.git/patch/?id=2c3762feddf7e66cf6b64d9058f625a715694a00";
       sha256 = "1wbzywh8lcc66n6y3pxs18h7cwkq6g216faz27san33jpl8ra1i9";
-      name = "kdelibs-D22989.patch";
+      name = "CVE-2019-14744.patch";
     })
   ];
 
