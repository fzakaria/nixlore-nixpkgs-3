From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] doxygen: adopt
Date: Thu, 31 Dec 2026 17:41:10 +0000
Message-ID: <609911.patch.394086f0754c@nixpkgs.nixlore.dev>
In-Reply-To: <609911@nixpkgs.nixlore.dev>
References: <609911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609911/commits/394086f0754c62c85e31b6ff4d76c026a416df4b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxygen/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/doxygen/package.nix b/pkgs/by-name/do/doxygen/package.nix
index aec4f3271379..23b17bcdae6d 100644
--- a/pkgs/by-name/do/doxygen/package.nix
+++ b/pkgs/by-name/do/doxygen/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://www.doxygen.nl/manual/changelog.html";
     description = "Source code documentation generator tool";
     mainProgram = "doxygen";
+    maintainers = with lib.maintainers; [ hythera ];
     longDescription = ''
       Doxygen is the de facto standard tool for generating documentation from
       annotated C++ sources, but it also supports other popular programming
