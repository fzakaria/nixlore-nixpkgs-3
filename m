From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustplayer: fix trailing whitespace
Date: Sat, 26 Dec 2026 13:29:39 +0000
Message-ID: <607637.patch.06646eda3810@nixpkgs.nixlore.dev>
In-Reply-To: <607637@nixpkgs.nixlore.dev>
References: <607637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607637/commits/06646eda3810799614fec70ace97b246a9f1e0e0
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustplayer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustplayer/package.nix b/pkgs/by-name/ru/rustplayer/package.nix
index 9058097104cd..0d2cecebe653 100644
--- a/pkgs/by-name/ru/rustplayer/package.nix
+++ b/pkgs/by-name/ru/rustplayer/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage {
   pname = "rustplayer";
-  version = "1.1.2-unstable-2026-06-02";
+  version = "1.1.4-unstable-2026-06-02";
 
   src = fetchFromGitHub {
     fetchSubmodules = true;
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage {
   postPatch = ''
     substituteInPlace thirdparty/ffmpeg-decoder-rs/Cargo.toml \
       --replace-fail ', "static", "build"]' ']'
-  ''; 
+  '';
   cargoHash = "sha256-Z/bIPcsy97PvabSckNHfJcY96ZlLxi72OMTtFctF/eE=";
 
   nativeBuildInputs = [
