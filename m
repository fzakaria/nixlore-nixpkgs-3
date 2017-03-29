From: "Aleksey Zhukov" <drdaeman@drdaeman.pp.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pycharm-community: 2016.3.2 -> 2017.1
Date: Wed, 29 Mar 2017 17:02:25 +0000
Message-ID: <24449.patch.5030fafdeeff@nixpkgs.nixlore.dev>
In-Reply-To: <24449@nixpkgs.nixlore.dev>
References: <24449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24449/commits/5030fafdeeffbe5e74413457767065e9441d951c
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index e4589088e7ff..e914b6964b56 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -256,12 +256,12 @@ in
 
   pycharm-community = buildPycharm rec {
     name = "pycharm-community-${version}";
-    version = "2016.3.2";
+    version = "2017.1";
     description = "PyCharm Community Edition";
     license = stdenv.lib.licenses.asl20;
     src = fetchurl {
       url = "https://download.jetbrains.com/python/${name}.tar.gz";
-      sha256 = "0fag5ng9n953mnf3gmxpac1icnb1qz6dybhqwjbr13qij8v2s2g1";
+      sha256 = "14p6f15n0927awgpsdsdqgmdfbbwkykrw5xggz5hnfl7d05i4sb6";
     };
     wmClass = "jetbrains-pycharm-ce";
   };
