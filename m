From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: 1.7.14 -> 1.7.17
Date: Wed, 30 Dec 2026 03:03:13 +0000
Message-ID: <609252.patch.13c010d8bc98@nixpkgs.nixlore.dev>
In-Reply-To: <609252@nixpkgs.nixlore.dev>
References: <609252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609252/commits/13c010d8bc985846528cc172da0dff5659dd9615
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog 1.7.15: https://github.com/aws/s2n-tls/releases/tag/v1.7.15
changelog 1.7.16: https://github.com/aws/s2n-tls/releases/tag/v1.7.16
changelog 1.7.17: https://github.com/aws/s2n-tls/releases/tag/v1.7.17
diff: https://github.com/aws/s2n-tls/compare/v1.7.14...v1.7.17

(cherry picked from commit e125e55b28ef2c13a7dd53e34693f70b569ff750)
---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 4a36940a7f59..733938d5290f 100644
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
