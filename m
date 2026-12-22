From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/33] mybbscan: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:34 +0000
Message-ID: <606072.patch.0d07491a8dd7@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/0d07491a8dd7c7e84fad802abd61c79602dd5633
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mybbscan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mybbscan/package.nix b/pkgs/by-name/my/mybbscan/package.nix
index 193b0ac3c9b4..c9f1363bf46f 100644
--- a/pkgs/by-name/my/mybbscan/package.nix
+++ b/pkgs/by-name/my/mybbscan/package.nix
@@ -38,7 +38,7 @@ python3Packages.buildPythonPackage rec {
     homepage = "https://github.com/0xB9/MyBBscan";
     # https://github.com/0xB9/MyBBscan/issues/12
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "mybbscan";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = lib.platforms.all;
