From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easysnap: 2018-10-28 -> 2018-11-20
Date: Tue, 20 Nov 2018 06:37:11 +0000
Message-ID: <50830.patch.b7c87a1a2143@nixpkgs.nixlore.dev>
In-Reply-To: <50830@nixpkgs.nixlore.dev>
References: <50830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50830/commits/b7c87a1a21430543c5a584cc82b29e3f1f2b7158
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/easysnap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/easysnap/default.nix b/pkgs/tools/backup/easysnap/default.nix
index 764a6e649d2a..d8643dbf9074 100644
--- a/pkgs/tools/backup/easysnap/default.nix
+++ b/pkgs/tools/backup/easysnap/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "easysnap-${version}";
-  version = "unstable-2018-10-28";
+  version = "unstable-2018-11-20";
 
   src = fetchFromGitHub {
     owner = "sjau";
