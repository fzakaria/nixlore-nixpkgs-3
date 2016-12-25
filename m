From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/88] nixpart: Update to latest master version
Date: Sun, 25 Dec 2016 06:10:34 +0000
Message-ID: <21403.patch.d39dd4039d27@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/d39dd4039d27fd0554d19a25943645ddcbec971d
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This incorporates the changes revolving around the size option.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/filesystems/nixpart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/nixpart/default.nix b/pkgs/tools/filesystems/nixpart/default.nix
index f6d6310bf1a9..1ab33206eed9 100644
--- a/pkgs/tools/filesystems/nixpart/default.nix
+++ b/pkgs/tools/filesystems/nixpart/default.nix
@@ -7,8 +7,8 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "aszlig";
     repo = "nixpart";
-    rev = "e22e1b5ccecf491949addffe9c0555ee55e76008";
-    sha256 = "1j1m7d180jmxngc95z5fghxzbhxw5ysvalnxpa94cmj0s4mp5ljx";
+    rev = "fb8163fc8831a8f931d03771ed2173aa66288312";
+    sha256 = "1z50afx6fqni3brinazabw0aa8i49hdg0a7p6calc8yaq1ccq9dm";
   };
 
   checkInputs = [ nix ];
