From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mango: 0.19.18 -> 0.19.22
Date: Thu, 24 Dec 2026 17:00:12 +0000
Message-ID: <606976.patch.f82eedeee71c@nixpkgs.nixlore.dev>
In-Reply-To: <606976@nixpkgs.nixlore.dev>
References: <606976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606976/commits/f82eedeee71ce75f512e38252bbac42c5f51a99a
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mango/package.nix b/pkgs/by-name/ma/mango/package.nix
index 5e98dd96ce4b..faddf3953a7d 100644
--- a/pkgs/by-name/ma/mango/package.nix
+++ b/pkgs/by-name/ma/mango/package.nix
@@ -27,13 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
   pname = "mango";
-  version = "0.19.18";
+  version = "0.19.22";
 
   src = fetchFromGitHub {
     owner = "mangowm";
     repo = "mango";
     tag = finalAttrs.version;
-    hash = "sha256-BqTdhyN9axwqMTAuNz+Ko+9FgAqmgYsz3LVyeq9rMwE=";
+    hash = "sha256-9jrjoAAR0qNKWTUwBXi9e7+XfRf5Myp0zChMDk5tzvU=";
   };
 
   nativeBuildInputs = [
