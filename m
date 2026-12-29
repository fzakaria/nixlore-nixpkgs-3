From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosage-tracker: 2.1.10 -> 2.1.11
Date: Tue, 29 Dec 2026 20:47:03 +0000
Message-ID: <609105.patch.70a7a97a2e4e@nixpkgs.nixlore.dev>
In-Reply-To: <609105@nixpkgs.nixlore.dev>
References: <609105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609105/commits/70a7a97a2e4e708933280a95870195450a5a828a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosage-tracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dosage-tracker/package.nix b/pkgs/by-name/do/dosage-tracker/package.nix
index 537d28b647c7..142ab8222d54 100644
--- a/pkgs/by-name/do/dosage-tracker/package.nix
+++ b/pkgs/by-name/do/dosage-tracker/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dosage";
-  version = "2.1.10";
+  version = "2.1.11";
 
   src = fetchFromGitHub {
     owner = "diegopvlk";
     repo = "Dosage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uy61kG3+E2oTtgFyFXO4iqJRQk9N0HNUcZ3oUk6wLyg=";
+    hash = "sha256-J8QQA1imi0kX0X3+rvF5Ywcsx0zNg9ypx721F+s2Q4w=";
   };
 
   # https://github.com/NixOS/nixpkgs/issues/318830
