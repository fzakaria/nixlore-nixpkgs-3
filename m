From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/33] python3Packages.ilcli: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:53 +0000
Message-ID: <606072.patch.bbacdc6e01e5@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/bbacdc6e01e5bf568586e041e90918733e54261b
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ilcli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ilcli/default.nix b/pkgs/development/python-modules/ilcli/default.nix
index c7cf161a8e38..4c1338bce674 100644
--- a/pkgs/development/python-modules/ilcli/default.nix
+++ b/pkgs/development/python-modules/ilcli/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage {
     description = "I like command-line interfaces";
     homepage = "https://github.com/cloudant/ilcli";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
   };
 }
