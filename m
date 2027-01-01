From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pflask: fix version
Date: Fri, 01 Jan 2027 20:58:13 +0000
Message-ID: <610287.patch.04a304d76af0@nixpkgs.nixlore.dev>
In-Reply-To: <610287@nixpkgs.nixlore.dev>
References: <610287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610287/commits/04a304d76af06f358945d12faad647c8c248f172
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflask/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pf/pflask/package.nix b/pkgs/by-name/pf/pflask/package.nix
index f823d49201f8..4e7b7388d32a 100644
--- a/pkgs/by-name/pf/pflask/package.nix
+++ b/pkgs/by-name/pf/pflask/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pflask";
-  version = "unstable-2018-01-23";
+  version = "0.2-unstable-2018-01-23";
 
   src = fetchFromGitHub {
     owner = "ghedo";
