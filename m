From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup! discourse-mail-receiver: init at 4.0.1
Date: Thu, 26 Mar 2020 18:04:48 +0000
Message-ID: <83438.patch.79c0cb5daf9c@nixpkgs.nixlore.dev>
In-Reply-To: <83438@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438/commits/79c0cb5daf9cd71fdc3eafe0c962fe8a44ab0ef5
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/discourse/mail-receiver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/discourse/mail-receiver.nix b/pkgs/servers/web-apps/discourse/mail-receiver.nix
index 6df5a6b5716d..d4a93bf4a72f 100644
--- a/pkgs/servers/web-apps/discourse/mail-receiver.nix
+++ b/pkgs/servers/web-apps/discourse/mail-receiver.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     sha256 = "17rqvj0z5fy928wx0pmdnay89f24y0gjrj215bjpfy2lnf5n5h67";
   };
 
-  buildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
 
   postPatch = ''
