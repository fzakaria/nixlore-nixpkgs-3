From: "lassulus" <lassulus@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bepasty: add setuptools
Date: Wed, 16 Oct 2019 07:51:08 +0000
Message-ID: <71218.patch.33fca0697a35@nixpkgs.nixlore.dev>
In-Reply-To: <71218@nixpkgs.nixlore.dev>
References: <71218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71218/commits/33fca0697a35252488fa28dc362801e4ff46df35
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e73d19040947d8d604189968d1b7c935e2f43c4)
---
 pkgs/tools/misc/bepasty/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
index a1e9f21c52cc..532d1155fbe0 100644
--- a/pkgs/tools/misc/bepasty/default.nix
+++ b/pkgs/tools/misc/bepasty/default.nix
@@ -14,6 +14,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     flask
     pygments
+    setuptools
     xstatic
     xstatic-bootbox
     xstatic-bootstrap
