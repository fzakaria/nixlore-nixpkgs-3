From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fish: remove unused argument
Date: Tue, 22 Dec 2026 06:27:59 +0000
Message-ID: <605871.patch.9250e3c269b4@nixpkgs.nixlore.dev>
In-Reply-To: <605871@nixpkgs.nixlore.dev>
References: <605871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605871/commits/9250e3c269b4c5732def8ef996e91b177de50830
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222062759.sp8VJNfM6br7oXAgLFxdroBzsv-9cB9OPvV9q3v1idI@z>

---
 pkgs/by-name/fi/fish/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 271279de203f..4e9859676c1c 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   buildPackages,
   coreutils,
   darwin,
