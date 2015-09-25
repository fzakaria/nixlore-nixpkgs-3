From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] alsa-tools: fix the name in the description
Date: Fri, 25 Sep 2015 10:28:58 +0000
Message-ID: <10053.patch.fe68bb5e6ca2@nixpkgs.nixlore.dev>
In-Reply-To: <10053@nixpkgs.nixlore.dev>
References: <10053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10053/commits/fe68bb5e6ca2aab4b072b34ef9fb74a64c623e7b
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/alsa-tools/default.nix b/pkgs/os-specific/linux/alsa-tools/default.nix
index a4e08f3e1ef5..36fc0ace8708 100644
--- a/pkgs/os-specific/linux/alsa-tools/default.nix
+++ b/pkgs/os-specific/linux/alsa-tools/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     homepage = http://www.alsa-project.org/;
-    description = "ALSA, the Advanced Linux Sound Architecture utils";
+    description = "ALSA, the Advanced Linux Sound Architecture tools";
 
     longDescription = ''
       The Advanced Linux Sound Architecture (ALSA) provides audio and
