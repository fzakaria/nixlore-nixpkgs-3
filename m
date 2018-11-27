From: "Scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] added accidently removed newline at the end of file
Date: Tue, 27 Nov 2018 12:51:09 +0000
Message-ID: <51110.patch.10d48b524c6f@nixpkgs.nixlore.dev>
In-Reply-To: <51110@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110/commits/10d48b524c6f73298d5a9fd4d2172785c3ac0c9f
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/mill/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index 6297a002313e..d42e3c214b6a 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -30,4 +30,4 @@
     platforms = platforms.unix;
   };
 
-}
\ No newline at end of file
+}
