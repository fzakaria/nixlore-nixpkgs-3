From: "Felix Singer" <singer.felix@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update homepage link of Mumble
Date: Sun, 03 Sep 2017 23:54:34 +0000
Message-ID: <28956.patch.f37f8c4b4b96@nixpkgs.nixlore.dev>
In-Reply-To: <28956@nixpkgs.nixlore.dev>
References: <28956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28956/commits/f37f8c4b4b96d58bea1bc4968b0da18ab4d894a3
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mumble/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 9f30d722fda4..a611e2cf3ee8 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -60,7 +60,7 @@ let
 
     meta = {
       description = "Low-latency, high quality voice chat software";
-      homepage = http://mumble.sourceforge.net/;
+      homepage = https://mumble.info;
       license = licenses.bsd3;
       maintainers = with maintainers; [ viric jgeerds wkennington ];
       platforms = platforms.linux;
