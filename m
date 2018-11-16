From: "Jean-Philippe Cugnet" <jean-philippe@cugnet.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlangR21: 21.1.1 -> 21.1.2
Date: Fri, 16 Nov 2018 19:06:14 +0000
Message-ID: <50470.patch.bdc04a7a724c@nixpkgs.nixlore.dev>
In-Reply-To: <50470@nixpkgs.nixlore.dev>
References: <50470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50470/commits/bdc04a7a724cb6f17cd8202ffef0c9c504c7e5a0
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/R21.nix b/pkgs/development/interpreters/erlang/R21.nix
index 381ffc75f8cf..1ca652eed660 100644
--- a/pkgs/development/interpreters/erlang/R21.nix
+++ b/pkgs/development/interpreters/erlang/R21.nix
@@ -1,8 +1,8 @@
 { mkDerivation }:
 
 mkDerivation rec {
-  version = "21.1.1";
-  sha256 = "1kgny4nvw40d93jn5f4y5bcfhdlshg79n2w7lr0xj35kgwkyci39";
+  version = "21.1.2";
+  sha256 = "0kn6ghr151b1qmbazc1c8k1r0wpsrqh9l3wrhfyxix3ld5yc3a5c";
 
   prePatch = ''
     substituteInPlace configure.in --replace '`sw_vers -productVersion`' '10.10'
