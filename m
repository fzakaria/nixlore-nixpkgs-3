From: "Guthrie McAfee Armstrong" <guthrie.armstrong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add "cross-platform" to Discord description
Date: Wed, 23 May 2018 06:33:16 +0000
Message-ID: <40968.patch.caa4847cbde7@nixpkgs.nixlore.dev>
In-Reply-To: <40968@nixpkgs.nixlore.dev>
References: <40968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40968/commits/caa4847cbde73a0bf5b5228adc0be7a63623c31e
X-GitHub-Login: gmarmstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index db0ec568baeb..09ead9b3de65 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     };
 
     meta = with stdenv.lib; {
-        description = "All-in-one voice and text chat for gamers";
+        description = "All-in-one cross-platform voice and text chat for gamers";
         homepage = https://discordapp.com/;
         downloadPage = "https://github.com/crmarsh/discord-linux-bugs";
         license = licenses.unfree;
