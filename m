From: "Nicolas Dietrich" <nicodietrich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meld3: license change from ZPL to Repoze (BSD-style)
Date: Sat, 26 Jul 2014 21:07:25 +0000
Message-ID: <3383.patch.4ebc990af4ed@nixpkgs.nixlore.dev>
In-Reply-To: <3383@nixpkgs.nixlore.dev>
References: <3383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3383/commits/4ebc990af4edf285d9effc48c3b5b61e149fa5ae
X-GitHub-Login: nidico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed12434280f0..4303dbf6d479 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4268,7 +4268,7 @@ rec {
     meta = {
       description = "An HTML/XML templating engine used by supervisor";
       homepage = https://github.com/supervisor/meld3;
-      license = "ZPL";
+      license = "free-non-copyleft";
     };
   };
 
