From: "Kier Davis" <kierdavis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pius: add myself as a maintainer
Date: Fri, 24 Nov 2017 11:34:03 +0000
Message-ID: <32000.patch.4017f0f7528d@nixpkgs.nixlore.dev>
In-Reply-To: <32000@nixpkgs.nixlore.dev>
References: <32000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32000/commits/4017f0f7528de3ed42c6f74722473673be07a8e2
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pius/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pius/default.nix b/pkgs/tools/security/pius/default.nix
index e9d4a7618736..908a47e6326f 100644
--- a/pkgs/tools/security/pius/default.nix
+++ b/pkgs/tools/security/pius/default.nix
@@ -33,6 +33,6 @@ pythonPackages.buildPythonApplication {
     license = stdenv.lib.licenses.gpl2;
 
     platforms = stdenv.lib.platforms.gnu;
-    maintainers = with stdenv.lib.maintainers; [ fuuzetsu ];
+    maintainers = with stdenv.lib.maintainers; [ fuuzetsu kierdavis ];
   };
 }
