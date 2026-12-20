From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quill-log: 14.0.0 -> 14.1.0
Date: Sun, 20 Dec 2026 23:18:58 +0000
Message-ID: <605259.patch.55e126754a2a@nixpkgs.nixlore.dev>
In-Reply-To: <605259@nixpkgs.nixlore.dev>
References: <605259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605259/commits/55e126754a2ad4669acc118c6ea9f94b5c5c0a6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quill-log/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quill-log/package.nix b/pkgs/by-name/qu/quill-log/package.nix
index 0af530d91b54..d3f011b516b9 100644
--- a/pkgs/by-name/qu/quill-log/package.nix
+++ b/pkgs/by-name/qu/quill-log/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quill-log";
-  version = "14.0.0";
+  version = "14.1.0";
 
   src = fetchFromGitHub {
     owner = "odygrd";
     repo = "quill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PGEjbONnAckZb6tg+CylLTMJhdrxEce48UgRZ6Ntr2I=";
+    hash = "sha256-pCnaCzNggjIpm/UIBZ5X/p7HB59yaujaKwUPaBakWGA=";
   };
 
   nativeBuildInputs = [ cmake ];
