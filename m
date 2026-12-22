From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] python3Packages.ssort: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:14:00 +0000
Message-ID: <606072.patch.623616ed4a5a@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/623616ed4a5a64a4ce01860dff9a3353ed03b539
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ssort/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ssort/default.nix b/pkgs/development/python-modules/ssort/default.nix
index 05fe622fa84f..b6ecc53cc263 100644
--- a/pkgs/development/python-modules/ssort/default.nix
+++ b/pkgs/development/python-modules/ssort/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     description = "Automatically sorting python statements within a module";
     homepage = "https://github.com/bwhmather/ssort";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "ssort";
   };
 }
