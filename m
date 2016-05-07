From: "laMudri" <lamudri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathpartir: init at 1.3.2
Date: Sat, 07 May 2016 17:59:47 +0000
Message-ID: <15292.patch.38271e7e60bb@nixpkgs.nixlore.dev>
In-Reply-To: <15292@nixpkgs.nixlore.dev>
References: <15292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15292/commits/38271e7e60bb1509cbc745f4322872cec6d288e8
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive-new/pkgs.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
index 62de54c61b40..9d2b96f4297e 100644
--- a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
+++ b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
@@ -14558,6 +14558,14 @@ tl: { # no indentation
   hasRunfiles = true;
   version = "1.00";
 };
+"mathpartir" = {
+  stripPrefix = 0;
+  md5.run = "5a3d37f8f396818f546a6cacd74a9786";
+  md5.doc = "838dabc769b9609af5948f3a7207f44d";
+  md5.source = "1f7473004a4367f5acf57b2820c89f2f";
+  hasRunfiles = true;
+  version = "1.3.2";
+};
 "mathpazo" = {
   stripPrefix = 0;
   md5.run = "c6f4e8ae7ffda23ce9360f533d12a2ba";
