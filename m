From: "Alexandre Peyroux" <alex@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] EditorConfig: add mirror
Date: Sun, 02 Oct 2016 15:03:35 +0000
Message-ID: <19163.patch.c7e6fc8a6d9a@nixpkgs.nixlore.dev>
In-Reply-To: <19163@nixpkgs.nixlore.dev>
References: <19163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19163/commits/c7e6fc8a6d9a56d86d0d45c7a796001db79ede51
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70d1bd1f42fd..3b1f890eea7a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6185,7 +6185,7 @@ in modules // {
     name = "EditorConfig-0.12.0";
 
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/89/b9/29a4d312d958d298cedf0019b60168dc680f79d7ca394664dd82cf4f66a3/${name}.tar.gz";
+      url = "mirror://pypi/E/EditorConfig/${name}.tar.gz";
       sha256 = "1ah5hnrjw8r3pq586rh1w1ykqpb2dwzhhjc04d0n95fza1a3k9zd";
     };
 
