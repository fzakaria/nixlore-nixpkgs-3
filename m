From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python.pkgs.google-pasta: add meta.changelog
Date: Sat, 16 May 2020 13:23:28 +0000
Message-ID: <87946.patch.99e84dbdcb2f@nixpkgs.nixlore.dev>
In-Reply-To: <87946@nixpkgs.nixlore.dev>
References: <87946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87946/commits/99e84dbdcb2f7072677c7791147a3c11ab14a83a
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-pasta/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/google-pasta/default.nix b/pkgs/development/python-modules/google-pasta/default.nix
index 2b6394ae6ba0..a7a25118478d 100644
--- a/pkgs/development/python-modules/google-pasta/default.nix
+++ b/pkgs/development/python-modules/google-pasta/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage rec {
   meta = {
     description = "An AST-based Python refactoring library";
     homepage    = "https://github.com/google/pasta";
+    # Usually the tag message contains a one-line summary of the changes.
+    changelog   = "https://github.com/google/pasta/releases/tag/v${version}";
     license     = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ timokau ];
   };
