From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minisat: fix maintainer
Date: Tue, 23 May 2017 03:58:31 +0000
Message-ID: <26011.patch.fdbcee03fe91@nixpkgs.nixlore.dev>
In-Reply-To: <26011@nixpkgs.nixlore.dev>
References: <26011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26011/commits/fdbcee03fe91d1dd1838f105c4b88ee7d6e6c619
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/minisat/unstable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/minisat/unstable.nix b/pkgs/applications/science/logic/minisat/unstable.nix
index f7f5c7a4b78d..9d63f32c5449 100644
--- a/pkgs/applications/science/logic/minisat/unstable.nix
+++ b/pkgs/applications/science/logic/minisat/unstable.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Compact and readable SAT solver";
-    maintainers = with maintainers; [ Mic92 ];
+    maintainers = with maintainers; [ mic92 ];
     platforms = platforms.unix;
     license = licenses.mit;
     homepage = "http://minisat.se/";
