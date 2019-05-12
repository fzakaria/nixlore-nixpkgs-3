From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixing invalid sha256
Date: Sun, 12 May 2019 08:11:26 +0000
Message-ID: <61349.patch.ec9d4497f0b4@nixpkgs.nixlore.dev>
In-Reply-To: <61349@nixpkgs.nixlore.dev>
References: <61349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61349/commits/ec9d4497f0b4280a12c9c02338b5be803fff12d6
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/demoit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/demoit/default.nix b/pkgs/servers/demoit/default.nix
index 11e0660df9ee..93db472270e2 100644
--- a/pkgs/servers/demoit/default.nix
+++ b/pkgs/servers/demoit/default.nix
@@ -12,7 +12,7 @@ buildGoPackage rec {
     owner = "dgageot";
     repo = "demoit";
     rev = "c1d4780620ebf083cb4a81b83c80e7547ff7bc23";
-    sha256 = "03h0ad3v9xfigrppbcxiykzgcrv3dnarm7m1vixi2j4n1340f7q6";
+    sha256 = "0l0pw0kzgnrk6a6f4ls3s82icjp7q9djbaxwfpjswbcfdzrsk4p2";
   };
 
   meta = with stdenv.lib; {
