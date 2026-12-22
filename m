From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-extra: 10.3.1 -> 10.6.0
Date: Tue, 22 Dec 2026 12:51:36 +0000
Message-ID: <605976.patch.a8106c8d5104@nixpkgs.nixlore.dev>
In-Reply-To: <605976@nixpkgs.nixlore.dev>
References: <605976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605976/commits/a8106c8d5104884b552890d48401314bf43dcceb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click-extra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click-extra/default.nix b/pkgs/development/python-modules/click-extra/default.nix
index 4d882d8f9325..ace4c8283298 100644
--- a/pkgs/development/python-modules/click-extra/default.nix
+++ b/pkgs/development/python-modules/click-extra/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "click-extra";
-  version = "10.3.1";
+  version = "10.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kdeldycke";
     repo = "click-extra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H5KNfhl4DtAkoe0Yo9F158m7ivnCU0B6t7Ngm8Wxtbk=";
+    hash = "sha256-MeU9EgGzF3KPmMPTqmOSDkAWgTzlQJCjuhzG5R85TpU=";
   };
 
   build-system = [ uv-build ];
