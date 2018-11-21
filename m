From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] remmina: use pname instead of name
Date: Wed, 21 Nov 2018 11:45:31 +0000
Message-ID: <50876.patch.cef08f162e7d@nixpkgs.nixlore.dev>
In-Reply-To: <50876@nixpkgs.nixlore.dev>
References: <50876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50876/commits/cef08f162e7dfd82858721c0d9579c36a1dee453
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Synthetica9 <git@hilhorst.be>
---
 pkgs/applications/networking/remote/remmina/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
index dc17ccc4a370..af2eece37df1 100644
--- a/pkgs/applications/networking/remote/remmina/default.nix
+++ b/pkgs/applications/networking/remote/remmina/default.nix
@@ -12,7 +12,7 @@
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
-  name = "remmina-${version}";
+  pname = "remmina";
   version = "1.2.32";
 
   src = fetchFromGitLab {
