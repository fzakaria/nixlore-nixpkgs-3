From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: 3.7.4 -> 3.7.10
Date: Thu, 05 Nov 2026 22:47:26 +0000
Message-ID: <583810.patch.dba0e85243fd@nixpkgs.nixlore.dev>
In-Reply-To: <583810@nixpkgs.nixlore.dev>
References: <583810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583810/commits/dba0e85243fd1366e05b3ec517acd95974e59e69
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105224726.ICqtZ8DvIG3gUJ7ZtMbkMgBgJuxsd96Hi2JjBjxL3vs@z>

https://iterm2.com/downloads.html
---
 pkgs/by-name/it/iterm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 3bfb6c38b830..3412351b1ec7 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
-  version = "3.7.4";
+  version = "3.7.10";
 
   src = fetchzip {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-H+6CTQZmQkuJRuk43DUlDxNox42j6Wj3YWOt28SAEyg=";
+    hash = "sha256-+SqSB/5OESeHszUMfzW7YyzJ2fsbYgWfq0k6Mgas/PM=";
   };
 
   dontFixup = true;
