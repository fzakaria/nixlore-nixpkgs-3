From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] obs-studio: add mistyttm to maintainers
Date: Wed, 16 Dec 2026 06:31:36 +0000
Message-ID: <603079.patch.2c42addf07f9@nixpkgs.nixlore.dev>
In-Reply-To: <603079@nixpkgs.nixlore.dev>
References: <603079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603079/commits/2c42addf07f901a5f058dec4555919840d123e35
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obs-studio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 53c74caf21e7..6b66c96d2a9e 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -373,6 +373,7 @@ stdenv.mkDerivation (finalAttrs: {
       materus
       fpletz
       moeleak
+      mistyttm
     ];
     teams = with lib.teams; [ obs ];
     license = with lib.licenses; [ gpl2Plus ] ++ optional withFdk fraunhofer-fdk;
