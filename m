From: "Ross MacLeod" <ross@confer.care>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2.7-future: #22590 remove platform restriction
Date: Wed, 15 Feb 2017 16:37:01 +0000
Message-ID: <22837.patch.f86b775268f3@nixpkgs.nixlore.dev>
In-Reply-To: <22837@nixpkgs.nixlore.dev>
References: <22837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22837/commits/f86b775268f39942daffe5a0e2ce45b38c1d0937
X-GitHub-Login: Dridus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7084938b965..f139780f71de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11912,7 +11912,6 @@ in {
       downloadPage = https://github.com/PythonCharmers/python-future/releases;
       license = licenses.mit;
       maintainers = with maintainers; [ prikhi ];
-      platforms = platforms.linux;
     };
   };
 
