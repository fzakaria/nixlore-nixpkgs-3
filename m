From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages: add mention to use sha256 checksums
Date: Sun, 10 Jan 2016 04:45:36 +0000
Message-ID: <12286.patch.febd87998ff3@nixpkgs.nixlore.dev>
In-Reply-To: <12286@nixpkgs.nixlore.dev>
References: <12286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12286/commits/febd87998ff3ca53912e501702abc02411832164
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6dcd5f6178f1..1d4491f8bb03 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1,5 +1,7 @@
 { pkgs, stdenv, python, self }:
 
+# When updating a package, use sha256 checksum instead of md5's from pypi!
+
 with pkgs.lib;
 
 let
