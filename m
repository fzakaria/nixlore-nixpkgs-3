From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scipopt-papilo: 3.0.1 -> 3.0.3
Date: Fri, 18 Sep 2026 14:19:12 +0000
Message-ID: <564607.patch.ecd0326007b0@nixpkgs.nixlore.dev>
In-Reply-To: <564607@nixpkgs.nixlore.dev>
References: <564607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564607/commits/ecd0326007b0768dd76339c6ecf84911214d9879
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260918141912.v_6ASDebPJ95dZFniqly5Ecrf3mD4izr9eEVafFiXPo@z>

---
 pkgs/by-name/sc/scipopt-papilo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
index 9feff0bdceea..b11e992ab42f 100644
--- a/pkgs/by-name/sc/scipopt-papilo/package.nix
+++ b/pkgs/by-name/sc/scipopt-papilo/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scipopt-papilo";
-  version = "3.0.1";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "papilo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YDaahgsE7NqTNE1WvkSp5DwyvfJrP19IcytTkM8VKZo=";
+    hash = "sha256-9VFXjYxYGbjtNaoIXFw5WhpUnDe2XVFMHpkw5H69CI8=";
   };
 
   nativeBuildInputs = [ cmake ];
