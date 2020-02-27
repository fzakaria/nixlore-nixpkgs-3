From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/misc/qcad/default.nix
Date: Thu, 27 Feb 2020 21:33:23 +0000
Message-ID: <81209.patch.fad4ada64a7b@nixpkgs.nixlore.dev>
In-Reply-To: <81209@nixpkgs.nixlore.dev>
References: <81209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81209/commits/fad4ada64a7b48054107d2b4930685b554b01eae
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qcad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
index bc823d162554..ce75722299b4 100644
--- a/pkgs/applications/misc/qcad/default.nix
+++ b/pkgs/applications/misc/qcad/default.nix
@@ -16,7 +16,7 @@ mkDerivationWith stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "qcad";
     repo = "qcad";
-    rev = version;
+    rev = "v${version}";
     sha256 = "1g295gljq051x09f4d8k586bkg3vs8z22dn3rxj6xrm6803z8zw2";
   };
 
