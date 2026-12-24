From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxisf: 0.2.17 -> 0.2.18
Date: Thu, 24 Dec 2026 01:18:12 +0000
Message-ID: <606728.patch.301f6559b646@nixpkgs.nixlore.dev>
In-Reply-To: <606728@nixpkgs.nixlore.dev>
References: <606728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606728/commits/301f6559b646a712a437a9b624b296543020e167
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxisf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxisf/package.nix b/pkgs/by-name/li/libxisf/package.nix
index 668dd2e2ef61..0fbcdee67756 100644
--- a/pkgs/by-name/li/libxisf/package.nix
+++ b/pkgs/by-name/li/libxisf/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxisf";
-  version = "0.2.17";
+  version = "0.2.18";
 
   src = fetchFromGitea {
     domain = "gitea.nouspiro.space";
     owner = "nou";
     repo = "libXISF";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EewSaLiutiuZklOXzGlIWM05LGVZiei/ouUMjRgS9EY=";
+    hash = "sha256-bPYZ14h5fTOEoVViqIGrYrhk2Ff4kWVxgLNkJUL0yik=";
   };
 
   patches = [
