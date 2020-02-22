From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csound-manual: unstable-2019-02-22 -> 6.14.0
Date: Sat, 22 Feb 2020 09:02:09 +0000
Message-ID: <80780.patch.a8ddf9e4206a@nixpkgs.nixlore.dev>
In-Reply-To: <80780@nixpkgs.nixlore.dev>
References: <80780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80780/commits/a8ddf9e4206a3d9ec7de58fcc2278cd114f75aa7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/csound/csound-manual/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/csound/csound-manual/default.nix b/pkgs/applications/audio/csound/csound-manual/default.nix
index 5cc8d71383b7..9cae84814141 100644
--- a/pkgs/applications/audio/csound/csound-manual/default.nix
+++ b/pkgs/applications/audio/csound/csound-manual/default.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "csound-manual";
-  version = "unstable-2019-02-22";
+  version = "6.14.0";
 
   src = fetchFromGitHub {
     owner = "csound";
