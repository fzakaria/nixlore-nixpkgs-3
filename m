From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ical2org: fix missing semicolon
Date: Sun, 17 Jun 2018 20:56:50 +0000
Message-ID: <42141.patch.976828f36aaa@nixpkgs.nixlore.dev>
In-Reply-To: <42141@nixpkgs.nixlore.dev>
References: <42141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42141/commits/976828f36aaa33833c8c1b9094c8b72a7d2a4f4c
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ical2org/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ical2org/default.nix b/pkgs/tools/misc/ical2org/default.nix
index 51509e7448b4..decc4afde0b9 100644
--- a/pkgs/tools/misc/ical2org/default.nix
+++ b/pkgs/tools/misc/ical2org/default.nix
@@ -22,6 +22,6 @@ buildGoPackage rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ swflint ];
     platforms = platforms.unix;
-  }
+  };
   
 }
