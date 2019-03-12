From: "Nick Tchayka" <nikitatchayka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump Discord version
Date: Tue, 12 Mar 2019 21:07:13 +0000
Message-ID: <57538.patch.d4b3cd3b3524@nixpkgs.nixlore.dev>
In-Reply-To: <57538@nixpkgs.nixlore.dev>
References: <57538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57538/commits/d4b3cd3b3524cb9e8f5d297a357f32065af1accc
X-GitHub-Login: NickSeagull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 2f563cc07a85..1749563b3931 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -7,7 +7,7 @@
 stdenv.mkDerivation rec {
 
     pname = "discord";
-    version = "0.0.8";
+    version = "0.0.9";
     name = "${pname}-${version}";
 
     src = fetchurl {
