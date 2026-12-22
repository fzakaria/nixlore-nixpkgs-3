From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] python3Packages.pytest-responses: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:58 +0000
Message-ID: <606072.patch.991b30b68d05@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/991b30b68d051cc0ebc038994cf708875e3ada59
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-responses/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-responses/default.nix b/pkgs/development/python-modules/pytest-responses/default.nix
index f5c7e733cd6e..e31a93d30992 100644
--- a/pkgs/development/python-modules/pytest-responses/default.nix
+++ b/pkgs/development/python-modules/pytest-responses/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/getsentry/pytest-responses";
     changelog = "https://github.com/getsentry/pytest-responses/blob/${version}/CHANGES";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "pytest-reponses";
   };
 }
