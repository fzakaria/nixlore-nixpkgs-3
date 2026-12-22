From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/33] seclists: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:40 +0000
Message-ID: <606072.patch.8d9273a7f82c@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/8d9273a7f82ca91ce09d5360768be48737851d19
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seclists/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
index 8d1907d70676..a6fc2144277b 100644
--- a/pkgs/by-name/se/seclists/package.nix
+++ b/pkgs/by-name/se/seclists/package.nix
@@ -29,9 +29,6 @@ stdenvNoCC.mkDerivation {
     description = "Collection of multiple types of lists used during security assessments, collected in one place";
     homepage = "https://github.com/danielmiessler/seclists";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      tochiaha
-      pamplemousse
-    ];
+    maintainers = with lib.maintainers; [ pamplemousse ];
   };
 }
