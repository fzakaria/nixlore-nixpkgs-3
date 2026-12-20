From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datalad-gooey: 0.2.0-unstable-2024-02-20 -> 0.2.0
Date: Sun, 20 Dec 2026 10:20:25 +0000
Message-ID: <605019.patch.640b83ad1253@nixpkgs.nixlore.dev>
In-Reply-To: <605019@nixpkgs.nixlore.dev>
References: <605019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605019/commits/640b83ad12531c0e098c304b4768cf409dd96612
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datalad-gooey/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datalad-gooey/default.nix b/pkgs/development/python-modules/datalad-gooey/default.nix
index b28858c30371..6069fdd509f4 100644
--- a/pkgs/development/python-modules/datalad-gooey/default.nix
+++ b/pkgs/development/python-modules/datalad-gooey/default.nix
@@ -18,7 +18,7 @@
 buildPythonPackage {
   pname = "datalad-gooey";
   # many bug fixes on `master` but no new release
-  version = "0.2.0-unstable-2024-02-20";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
