From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/88] nixpart: Update to latest master version
Date: Sun, 25 Dec 2016 06:10:54 +0000
Message-ID: <21403.patch.4fbea844332e@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/4fbea844332e2df2c67ff55a0625c1e68148ba0e
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for JSON and drops XML support and thus brings nixpart in
par with our current storage module.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/filesystems/nixpart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/nixpart/default.nix b/pkgs/tools/filesystems/nixpart/default.nix
index 1ab33206eed9..3f5f732d0202 100644
--- a/pkgs/tools/filesystems/nixpart/default.nix
+++ b/pkgs/tools/filesystems/nixpart/default.nix
@@ -7,8 +7,8 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "aszlig";
     repo = "nixpart";
-    rev = "fb8163fc8831a8f931d03771ed2173aa66288312";
-    sha256 = "1z50afx6fqni3brinazabw0aa8i49hdg0a7p6calc8yaq1ccq9dm";
+    rev = "1c52c26bcd9b8f939b0be04face8f704cda80067";
+    sha256 = "1zzgffsrap767rjs9m37havgmclibvh1z67cljkiz4cqk12ivciq";
   };
 
   checkInputs = [ nix ];
