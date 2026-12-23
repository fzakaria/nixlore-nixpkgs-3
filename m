From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.38.4 -> 2.39.0
Date: Wed, 23 Dec 2026 08:01:15 +0000
Message-ID: <606310.patch.1f9e49b8def9@nixpkgs.nixlore.dev>
In-Reply-To: <606310@nixpkgs.nixlore.dev>
References: <606310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606310/commits/1f9e49b8def94db3aeb489ac74e67cc2f8c2d95b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223080115.FgMXptGjgLP4d_hd-LnrQJgDNzKi76A0zRXD-pcdqYQ@z>

---
 pkgs/by-name/nt/ntfy-sh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 942f55b35287..a1ecc43bfd70 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -18,7 +18,7 @@ buildGoModule (
     ui = buildNpmPackage {
       inherit (finalAttrs) src version;
       pname = "ntfy-sh-ui";
-      npmDepsHash = "sha256-wb4RX6+c4Xj/Y7tW/OhWA90Rf4cjQHob5k96V/5nrPw=";
+      npmDepsHash = "sha256-qxTU4mJdRKCR/FGuKZfScjygYKybwKsPfnclkEaEJDQ=";
 
       prePatch = ''
         cd web/
@@ -38,16 +38,16 @@ buildGoModule (
   in
   {
     pname = "ntfy-sh";
-    version = "2.38.4";
+    version = "2.39.0";
 
     src = fetchFromGitHub {
       owner = "binwiederhier";
       repo = "ntfy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-YV62FvYO8gn1/CAB2YvoBoNAMx8Xrjjj9M9Zyb/4Mxo=";
+      hash = "sha256-o0w5PyozjHTXaG2n1BQEy4UIYXuJm2HFcSPkAGdH8oA=";
     };
 
-    vendorHash = "sha256-SkkT1/x/qrm4IIAv9jBk0lyzaplcQShCLkCDPKkjZwQ=";
+    vendorHash = "sha256-hXgXw/db3tMne5qKbu7EHy6r1yMkxY059F1pUbYvvew=";
 
     doCheck = false;
 
