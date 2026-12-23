From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betteralign: 0.16.2 -> 0.16.3
Date: Wed, 23 Dec 2026 21:57:00 +0000
Message-ID: <606666.patch.cdf9193976a3@nixpkgs.nixlore.dev>
In-Reply-To: <606666@nixpkgs.nixlore.dev>
References: <606666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606666/commits/cdf9193976a38d99a5253602eaeed83abe11c3e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betteralign/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/betteralign/package.nix b/pkgs/by-name/be/betteralign/package.nix
index a6308de7a94c..380f829eeb9d 100644
--- a/pkgs/by-name/be/betteralign/package.nix
+++ b/pkgs/by-name/be/betteralign/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "betteralign";
-  version = "0.16.2";
+  version = "0.16.3";
 
   src = fetchFromGitHub {
     owner = "dkorunic";
     repo = "betteralign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hVQUzq9A/Th6BiW5PGHWNyTvO4RC5TKf6TeojsuTNDY=";
+    hash = "sha256-kUXkAk0zUZ7mFedCMXB3r8CEeHRzEJ/Nau57GCXKSF0=";
 
     # Trick for getting accurate commit, source date and timestamp for ldflags
     # Required by upstream https://github.com/dkorunic/betteralign/blob/346baa9c9dd024bfe55302c9d7d0ca46b2734c1c/.goreleaser.yml
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-oD/vjHnloVGV4I9G/6fADGAkxLehp8JRXsGUfwdRCVY=";
+  vendorHash = "sha256-QMG1ODnzw5Mqmsds86K+nQCRcRdZu7zjp14T/RxA4AM=";
 
   env.CGO_ENABLED = 0;
 
