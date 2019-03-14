From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] !fixup
Date: Thu, 14 Mar 2019 20:36:25 +0000
Message-ID: <57663.patch.27f845a20a87@nixpkgs.nixlore.dev>
In-Reply-To: <57663@nixpkgs.nixlore.dev>
References: <57663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57663/commits/27f845a20a87a5c592ded5d3028572100a53df8c
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/csound/csound-manual/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/csound/csound-manual/default.nix b/pkgs/applications/audio/csound/csound-manual/default.nix
index 628eef570d37..df0fcb0ee9cd 100644
--- a/pkgs/applications/audio/csound/csound-manual/default.nix
+++ b/pkgs/applications/audio/csound/csound-manual/default.nix
@@ -5,8 +5,8 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "3b0bdc83f9245261b4b85a57c3ed636d5d924a4f";
   pname = "csound-manual";
+  version = "unstable-2019-02-22";
 
   src = fetchFromGitHub {
     owner = "csound";
