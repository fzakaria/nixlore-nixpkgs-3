From: "ash lea" <ashlea@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gmrender-resurrect: add ashkitten as maintainer
Date: Sun, 20 Oct 2019 22:14:35 +0000
Message-ID: <71474.patch.b4fef998878a@nixpkgs.nixlore.dev>
In-Reply-To: <71474@nixpkgs.nixlore.dev>
References: <71474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71474/commits/b4fef998878a7f331bc051b7df37f2ceb6381ef0
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gmrender-resurrect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
index df5a37c883a5..415fc2a7a6af 100644
--- a/pkgs/tools/networking/gmrender-resurrect/default.nix
+++ b/pkgs/tools/networking/gmrender-resurrect/default.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation {
     homepage = https://github.com/hzeller/gmrender-resurrect;
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = [ maintainers.koral ];
+    maintainers = [ maintainers.koral maintainers.ashkitten ];
   };
 }
