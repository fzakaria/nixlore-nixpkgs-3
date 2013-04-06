From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] licenses: Fix typo
Date: Sat, 06 Apr 2013 16:42:38 +0000
Message-ID: <452.patch.b5f5546b3287@nixpkgs.nixlore.dev>
In-Reply-To: <452@nixpkgs.nixlore.dev>
References: <452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452/commits/b5f5546b328719353d9a455f02e04d3db6118dd8
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/lib/licenses.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/lib/licenses.nix b/pkgs/lib/licenses.nix
index b3804032a09f..6e421840c421 100644
--- a/pkgs/lib/licenses.nix
+++ b/pkgs/lib/licenses.nix
@@ -203,6 +203,7 @@
     shortName = "ZPT2.1";
     fullName = "Zope Public License 2.1";
     url = "http://old.zope.org/Resources/License/ZPL-2.1";
+  };
 
   amd = {
     shortName = "amd";
