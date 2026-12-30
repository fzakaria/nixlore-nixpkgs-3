From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gotenberg-client: 1.2.0 -> 2.0.0
Date: Wed, 30 Dec 2026 00:26:10 +0000
Message-ID: <609213.patch.8bc9820a8c18@nixpkgs.nixlore.dev>
In-Reply-To: <609213@nixpkgs.nixlore.dev>
References: <609213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609213/commits/8bc9820a8c18132a1e199854eaf9852ca7bb12c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gotenberg-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gotenberg-client/default.nix b/pkgs/development/python-modules/gotenberg-client/default.nix
index ddac0839f7ec..c10a18b9ee0e 100644
--- a/pkgs/development/python-modules/gotenberg-client/default.nix
+++ b/pkgs/development/python-modules/gotenberg-client/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "gotenberg-client";
-  version = "1.2.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stumpylog";
     repo = "gotenberg-client";
     tag = version;
-    hash = "sha256-VfJ6fA2/prv2guPT6XFm+EKg9Mp36TXBsdfgydlQJTA=";
+    hash = "sha256-9tEmAy3pYlc/ON7qKZLiuRh7ae79IIf2V3oxgjSsiU8=";
   };
 
   build-system = [ hatchling ];
