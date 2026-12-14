From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reactivex: 6.1.1 -> 6.1.2
Date: Mon, 14 Dec 2026 20:30:29 +0000
Message-ID: <602473.patch.f7d421e8ca29@nixpkgs.nixlore.dev>
In-Reply-To: <602473@nixpkgs.nixlore.dev>
References: <602473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602473/commits/f7d421e8ca2942ff9f95521c9220e0924d479145
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reactivex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reactivex/default.nix b/pkgs/development/python-modules/reactivex/default.nix
index 9a541b7b249c..580a32a160c1 100644
--- a/pkgs/development/python-modules/reactivex/default.nix
+++ b/pkgs/development/python-modules/reactivex/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reactivex";
-  version = "6.1.1";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ReactiveX";
     repo = "RxPY";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BFQJvLShPfZBXqnNOY0drB6bq5f+BXVZ34zwGBJRr3g=";
+    hash = "sha256-S4+VVI3eq+vIhwcDBg8C6vGVkFQkaUOE8FPAAhoZUFA=";
   };
 
   build-system = [ hatchling ];
