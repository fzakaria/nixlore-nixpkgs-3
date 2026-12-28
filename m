From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serialdv: 1.1.5 -> 1.2.1
Date: Mon, 28 Dec 2026 11:32:46 +0000
Message-ID: <608426.patch.c9b6d09fec2a@nixpkgs.nixlore.dev>
In-Reply-To: <608426@nixpkgs.nixlore.dev>
References: <608426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608426/commits/c9b6d09fec2a58172d8541336885a6304b6b654d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serialdv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/serialdv/package.nix b/pkgs/by-name/se/serialdv/package.nix
index 5ceba2aa2830..5fdfd92a523f 100644
--- a/pkgs/by-name/se/serialdv/package.nix
+++ b/pkgs/by-name/se/serialdv/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "serialdv";
-  version = "1.1.5";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "serialdv";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-uswddoIpTXqsvjM2/ygdud9jZHTemLn9Dlv9FBXXKow=";
+    sha256 = "sha256-ziDtd7XoDHtUKRxlVgPTQ0FJPrvSY05OCgcaBPncxQs=";
   };
 
   nativeBuildInputs = [ cmake ];
