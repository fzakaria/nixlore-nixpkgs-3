From: "David McKay" <david.andrew.mckay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add rawkode as Maintainer
Date: Tue, 14 Aug 2018 10:54:07 +0000
Message-ID: <45021.patch.5cc587abbeec@nixpkgs.nixlore.dev>
In-Reply-To: <45021@nixpkgs.nixlore.dev>
References: <45021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45021/commits/5cc587abbeec3e155d75a71ac022c51b6cf3ae5f
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wavebox/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index e7a02423dcfc..4834d2694826 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -56,6 +56,7 @@ in stdenv.mkDerivation rec {
     description = "Wavebox messaging application";
     homepage = https://wavebox.io;
     license = licenses.mpl20;
+    maintainers = with maintainers; [ rawkode ];
     platforms = ["x86_64-linux"];
     hydraPlatforms = [];
   };
