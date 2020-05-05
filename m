From: "Jon" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rfc 45
Date: Tue, 05 May 2020 19:56:30 +0000
Message-ID: <86984.patch.9796a693df5d@nixpkgs.nixlore.dev>
In-Reply-To: <86984@nixpkgs.nixlore.dev>
References: <86984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86984/commits/9796a693df5d2ea5c371a28a754c08808f5c8b53
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/heudiconv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/heudiconv/default.nix b/pkgs/development/python-modules/heudiconv/default.nix
index 57451251f4a0..29a29a3b6522 100644
--- a/pkgs/development/python-modules/heudiconv/default.nix
+++ b/pkgs/development/python-modules/heudiconv/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   checkPhase = "pytest -k 'not test_dlad and not test_monitor' heudiconv/tests";
 
   meta = with stdenv.lib; {
-    homepage = https://heudiconv.readthedocs.io;
+    homepage = "https://heudiconv.readthedocs.io";
     description = "Flexible DICOM converter for organizing imaging data";
     license = licenses.asl20;
     maintainers = with maintainers; [ bcdarwin ];
