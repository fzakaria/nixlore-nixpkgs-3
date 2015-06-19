From: "Travis B. Hartwell" <nafai@travishartwell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electron: Added myself as maintainer.
Date: Fri, 19 Jun 2015 21:37:38 +0000
Message-ID: <8422.patch.1682bd707a8e@nixpkgs.nixlore.dev>
In-Reply-To: <8422@nixpkgs.nixlore.dev>
References: <8422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8422/commits/1682bd707a8e94b92866f802fdbfb5cc093d37b0
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/8422#issuecomment-113695261
---
 lib/maintainers.nix                         | 1 +
 pkgs/development/tools/electron/default.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 10036c193604..7c47e7249383 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -226,6 +226,7 @@
   thoughtpolice = "Austin Seipp <aseipp@pobox.com>";
   titanous = "Jonathan Rudenberg <jonathan@titanous.com>";
   tomberek = "Thomas Bereknyei <tomberek@gmail.com>";
+  travisbhartwell = "Travis B. Hartwell <nafai@travishartwell.net>";
   trino = "Hubert Mühlhans <muehlhans.hubert@ekodia.de>";
   tstrobel = "Thomas Strobel <ts468@cam.ac.uk>";
   ttuegel = "Thomas Tuegel <ttuegel@gmail.com>";
diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
index 4589b07343b4..b3867be6377c 100644
--- a/pkgs/development/tools/electron/default.nix
+++ b/pkgs/development/tools/electron/default.nix
@@ -43,7 +43,7 @@ in stdenv.mkDerivation rec {
     description = "Cross platform desktop application shell";
     homepage = https://github.com/atom/electron;
     license = licenses.mit;
-    maintainers = [ maintainers.fluffynukeit ];
+    maintainers = [ maintainers.travisbhartwell ];
     platforms = [ "x86_64-linux" ];
   };
 }
