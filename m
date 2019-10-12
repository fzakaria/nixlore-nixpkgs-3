From: "Jonathan Queiroz" <dev@johnjq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Address comment
Date: Sat, 12 Oct 2019 07:10:04 +0000
Message-ID: <71019.patch.42738dbb9e88@nixpkgs.nixlore.dev>
In-Reply-To: <71019@nixpkgs.nixlore.dev>
References: <71019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71019/commits/42738dbb9e883ab7dffc884094e018eb77a3dadc
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sshping/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/sshping/default.nix b/pkgs/tools/networking/sshping/default.nix
index 2bdc782227e9..20f0eaa7e471 100644
--- a/pkgs/tools/networking/sshping/default.nix
+++ b/pkgs/tools/networking/sshping/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     '';
 
   meta = with stdenv.lib; {
-    homepage = https://github.com/spook/sshping;
+    homepage = "https://github.com/spook/sshping";
     description = "Measure character-echo latency and bandwidth for an interactive ssh session";
     license = licenses.mit;
     platforms = platforms.unix;
