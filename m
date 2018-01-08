From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add author
Date: Mon, 08 Jan 2018 13:37:47 +0000
Message-ID: <33608.patch.dea25c7a5b17@nixpkgs.nixlore.dev>
In-Reply-To: <33608@nixpkgs.nixlore.dev>
References: <33608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33608/commits/dea25c7a5b171cea37d505fe5b3391c01067ce5a
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/postman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/postman/default.nix b/pkgs/development/postman/default.nix
index c76808ed334f..5d9ac12bd74a 100644
--- a/pkgs/development/postman/default.nix
+++ b/pkgs/development/postman/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     description = "GUI for API development";
     homepage = https://www.getpostman.com;
     license = licenses.postman;
-    maintainers = [ manveru ];
+    maintainers = [ maintainers.manveru ];
     platforms = ["x86_64-linux"];
     longDescription = ''
       A powerful GUI platform to make your API development faster & easier, from
