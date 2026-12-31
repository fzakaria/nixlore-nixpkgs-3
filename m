From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] s2n-tls: 1.7.14 -> 1.7.17
Date: Thu, 31 Dec 2026 11:25:34 +0000
Message-ID: <609787.patch.e125e55b28ef@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/e125e55b28ef2c13a7dd53e34693f70b569ff750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112534.riVfWAS-PI6nMVLAvqhNNxBo4gmFgaioeZLp2CdhH1I@z>

changelog 1.7.15: https://github.com/aws/s2n-tls/releases/tag/v1.7.15
changelog 1.7.16: https://github.com/aws/s2n-tls/releases/tag/v1.7.16
changelog 1.7.17: https://github.com/aws/s2n-tls/releases/tag/v1.7.17
diff: https://github.com/aws/s2n-tls/compare/v1.7.14...v1.7.17
---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 9fb360fc06f1..42285f4f974b 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2n-tls";
-  version = "1.7.14";
+  version = "1.7.17";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GkRkhfOZsUn35A7S0EExxNcsVN5nudhdgKuEhfJto+w=";
+    hash = "sha256-AZ9LLyZeRT75DNszWrtlduDQNXhM3EXDyVREsaGUnFA=";
   };
 
   outputs = [
