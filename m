From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swpui: 0.10.1 -> 0.11.0
Date: Sat, 19 Dec 2026 13:03:59 +0000
Message-ID: <604645.patch.ad0c53e511de@nixpkgs.nixlore.dev>
In-Reply-To: <604645@nixpkgs.nixlore.dev>
References: <604645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604645/commits/ad0c53e511de9c80f64c462b67cac158d35de63e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swpui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swpui/package.nix b/pkgs/by-name/sw/swpui/package.nix
index 3291233afe5b..b60c8b22e545 100644
--- a/pkgs/by-name/sw/swpui/package.nix
+++ b/pkgs/by-name/sw/swpui/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "swpui";
-  version = "0.10.1";
+  version = "0.11.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "beeb";
     repo = "swpui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VbwaZKni5no+ei7fXi14QUJMjL6PHB2ck0n50kQMlaw=";
+    hash = "sha256-/o2q9jb4BPmYUHxWKMFWeTj7SHBvgQt5vepysIdkid4=";
   };
 
-  cargoHash = "sha256-rrC0TUbFjlWjdUEa+aYtirjXUSuc83bl4uGX6Tkr37M=";
+  cargoHash = "sha256-v75fC811FiAG7HMSeNifvk/Pj67fptcEeMwstNAcf3c=";
 
   meta = {
     description = "TUI utility to search and replace with a focus on ergonomics, speed and case-awareness";
