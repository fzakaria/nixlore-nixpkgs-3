From: "Gabriel Adomnicai" <gabesoft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Added maintainers
Date: Sat, 02 Sep 2017 19:30:55 +0000
Message-ID: <28904.patch.84c47a32cfe9@nixpkgs.nixlore.dev>
In-Reply-To: <28904@nixpkgs.nixlore.dev>
References: <28904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28904/commits/84c47a32cfe9e64d6ef271cde1b154000852e303
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix               | 1 +
 pkgs/tools/misc/mmake/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 0859fba7b1d5..163cb38384f2 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -212,6 +212,7 @@
   fuuzetsu = "Mateusz Kowalczyk <fuuzetsu@fuuzetsu.co.uk>";
   fuzzy-id = "Thomas Bach <hacking+nixos@babibo.de>";
   fxfactorial = "Edgar Aroutiounian <edgar.factorial@gmail.com>";
+  gabesoft = "Gabriel Adomnicai <gabesoft@gmail.com>";
   gal_bolle = "Florent Becker <florent.becker@ens-lyon.org>";
   garbas = "Rok Garbas <rok@garbas.si>";
   garrison = "Jim Garrison <jim@garrison.cc>";
diff --git a/pkgs/tools/misc/mmake/default.nix b/pkgs/tools/misc/mmake/default.nix
index d8be852a765c..ce8ad76ba829 100644
--- a/pkgs/tools/misc/mmake/default.nix
+++ b/pkgs/tools/misc/mmake/default.nix
@@ -20,5 +20,6 @@ buildGoPackage rec {
     description = "Mmake is a small program which wraps make to provide additional functionality, such as user-friendly help output, remote includes, and eventually more. It otherwise acts as a pass-through to standard make.";
     license = licenses.mit;
     platforms = platforms.all;
+    maintainers = [ maintainers.gabesoft ];
   };
 }
