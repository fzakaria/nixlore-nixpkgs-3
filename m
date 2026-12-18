From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] speedread: fix version
Date: Fri, 18 Dec 2026 23:03:06 +0000
Message-ID: <604439.patch.39d628973be1@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/39d628973be17e555fb843efc6b5c1403a2131ea
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedread/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speedread/package.nix b/pkgs/by-name/sp/speedread/package.nix
index a03368cdb878..47e313099de7 100644
--- a/pkgs/by-name/sp/speedread/package.nix
+++ b/pkgs/by-name/sp/speedread/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "speedread";
-  version = "unstable-2016-09-21";
+  version = "1.0-unstable-2016-09-21";
 
   src = fetchFromGitHub {
     owner = "pasky";
