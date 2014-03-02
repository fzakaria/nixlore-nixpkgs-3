From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] checksec: add homepage
Date: Sun, 02 Mar 2014 12:19:22 +0000
Message-ID: <1867.patch.6a88b95ac709@nixpkgs.nixlore.dev>
In-Reply-To: <1867@nixpkgs.nixlore.dev>
References: <1867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1867/commits/6a88b95ac7092475e37ab7d907ed77fab4c9de51
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/os-specific/linux/checksec/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
index 5e5ed6da1c92..0f3b87361f83 100644
--- a/pkgs/os-specific/linux/checksec/default.nix
+++ b/pkgs/os-specific/linux/checksec/default.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A tool for checking security bits on executables";
+    homepage    = "http://www.trapkit.de/tools/checksec.html";
     platforms   = stdenv.lib.platforms.linux;
     license     = stdenv.lib.licenses.bsd3;
     maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
