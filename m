From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atkinson-hyperlegible: set __structuredAttrs, strictDeps
Date: Tue, 22 Dec 2026 18:49:00 +0000
Message-ID: <606059.patch.21a61175adc3@nixpkgs.nixlore.dev>
In-Reply-To: <606059@nixpkgs.nixlore.dev>
References: <606059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606059/commits/21a61175adc3d4d2864cea58254fcce7d46bc523
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkinson-hyperlegible/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/at/atkinson-hyperlegible/package.nix b/pkgs/by-name/at/atkinson-hyperlegible/package.nix
index eca05836d4da..41b0f5c680c4 100644
--- a/pkgs/by-name/at/atkinson-hyperlegible/package.nix
+++ b/pkgs/by-name/at/atkinson-hyperlegible/package.nix
@@ -9,6 +9,9 @@ stdenvNoCC.mkDerivation {
   pname = "atkinson-hyperlegible";
   version = "0-unstable-2021-04-29";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   outputs = [
     "out"
     "webfont"
