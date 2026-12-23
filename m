From: "syhner" <71605633+syhner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinentry_mac: add syhner to maintainers
Date: Wed, 23 Dec 2026 20:19:30 +0000
Message-ID: <606615.patch.a4c881498bc7@nixpkgs.nixlore.dev>
In-Reply-To: <606615@nixpkgs.nixlore.dev>
References: <606615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606615/commits/a4c881498bc7b33f08e52ffd5fcae5cccd5ddd9d
X-GitHub-Login: syhner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/mac.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 6b354ef48d23..6bf25f70541f 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation rec {
     description = "Pinentry for GPG on Mac";
     license = lib.licenses.gpl2Plus;
     homepage = "https://github.com/GPGTools/pinentry";
+    maintainers = with lib.maintainers; [ syhner ];
     platforms = lib.platforms.darwin;
     mainProgram = "pinentry-mac";
   };
