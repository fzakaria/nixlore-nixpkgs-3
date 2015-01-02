From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mjpg-streamer: renamed attribute mjpg_streamer to mjpg-streamer
Date: Fri, 02 Jan 2015 17:25:31 +0000
Message-ID: <5532.patch.d4b80026dfd0@nixpkgs.nixlore.dev>
In-Reply-To: <5532@nixpkgs.nixlore.dev>
References: <5532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5532/commits/d4b80026dfd04a6a38947bc556304596cf12a663
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9913a61dac48..cf2b130bd8bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9406,7 +9406,7 @@ let
     inherit (vamp) vampSDK;
   };
 
-  mjpg_streamer = callPackage ../applications/video/mjpg-streamer { };
+  mjpg-streamer = callPackage ../applications/video/mjpg-streamer { };
 
   mmex = callPackage ../applications/office/mmex { };
 
