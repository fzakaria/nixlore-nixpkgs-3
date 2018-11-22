From: "Fritz Otlinghaus" <scriptkiddi@fap-studios.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/applications/networking/instant-messengers/sky/default.nix
Date: Thu, 22 Nov 2018 06:09:41 +0000
Message-ID: <50911.patch.d1d1af977395@nixpkgs.nixlore.dev>
In-Reply-To: <50911@nixpkgs.nixlore.dev>
References: <50911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50911/commits/d1d1af977395aea5b2db9596e56160db55afec6d
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/sky/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/sky/default.nix b/pkgs/applications/networking/instant-messengers/sky/default.nix
index 7ccf73fbcaa7..54477359d667 100644
--- a/pkgs/applications/networking/instant-messengers/sky/default.nix
+++ b/pkgs/applications/networking/instant-messengers/sky/default.nix
@@ -16,7 +16,7 @@
   });
 in
 stdenv.mkDerivation rec {
-  version_major = "2.1.7295";
+  version_major = "2.1.7369";
   version_minor = "1";
   version = version_major + "." + version_minor;
   name = "sky-${version}";
