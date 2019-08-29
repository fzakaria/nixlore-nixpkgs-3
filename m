From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] zsh-history: unsable 2019-08-29 -> 2019-09-27
Date: Thu, 29 Aug 2019 08:33:29 +0000
Message-ID: <67670.patch.887c1741dc5d@nixpkgs.nixlore.dev>
In-Reply-To: <67670@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670/commits/887c1741dc5dbc26f2e25d45552a6b37dea8ada5
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-history/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
index d9191f3e9476..09d610933549 100644
--- a/pkgs/shells/zsh/zsh-history/default.nix
+++ b/pkgs/shells/zsh/zsh-history/default.nix
@@ -4,13 +4,13 @@ with lib;
 
 buildGoPackage rec {
   pname = "zsh-history";
-  version = "2019-08-29";
+  version = "2019-10-27";
 
   src = fetchFromGitHub {
     owner = "b4b4r07";
     repo = "history";
-    rev = "108698699b5fa03faec1bba1bdf7b8d1204535e6";
-    sha256 = "0c11m7nkxc904zl3qf07h2an1dis6iizrvyfnhp1nslnmjrkida4";
+    rev = "527e6f51873992fbf9c1aad70aa3009a0027a8de";
+    sha256 = "12dc380zfg3b9k7rcsyzi9dxqh28c4957b3fsx1nxvqvdm3ralm2";
   };
 
   goDeps = ./deps.nix;
