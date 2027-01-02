From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libation: update GitHub repository owner
Date: Sat, 02 Jan 2027 15:38:00 +0000
Message-ID: <610659.patch.9abb6229e19e@nixpkgs.nixlore.dev>
In-Reply-To: <610659@nixpkgs.nixlore.dev>
References: <610659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610659/commits/9abb6229e19e9e6f3e51560d3024e7d43e519533
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index 4c49446f6cb0..1a454476b029 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -20,7 +20,7 @@ buildDotnetModule rec {
   version = "14.3.7";
 
   src = fetchFromGitHub {
-    owner = "rmcrackan";
+    owner = "LibationOrg";
     repo = "Libation";
     tag = "v${version}";
     hash = "sha256-lO7TkX9c2Qj7f324PmZ70VI/dcKeuznMUJldEsGbj3I=";
@@ -79,9 +79,9 @@ buildDotnetModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/rmcrackan/Libation/releases/tag/v${version}";
+    changelog = "https://github.com/LibationOrg/Libation/releases/tag/v${version}";
     description = "Audible audiobook manager";
-    homepage = "https://github.com/rmcrackan/Libation";
+    homepage = "https://github.com/LibationOrg/Libation";
     license = lib.licenses.gpl3Plus;
     mainProgram = "libation";
     maintainers = with lib.maintainers; [
