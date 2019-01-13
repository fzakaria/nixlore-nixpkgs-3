From: "quinn" <6AA4FD@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Nicotine-plus: proper indenting for longDescription
Date: Sun, 13 Jan 2019 00:39:39 +0000
Message-ID: <53861.patch.3399b9f09912@nixpkgs.nixlore.dev>
In-Reply-To: <53861@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861/commits/3399b9f09912be3e5093ae61ef5f5a470976ca7e
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/nicotine-plus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/nicotine-plus/default.nix b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
index 8c84efe703e8..53cb4f9c08e7 100644
--- a/pkgs/applications/networking/p2p/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
@@ -20,8 +20,8 @@ python2Packages.buildPythonApplication rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ "6AA4FD" ];
     longDescription = ''
-    Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,
-    a peer to peer file sharing network generally used for music.
+      Nicotine+ is an updated fork of the popular Nicotine client for Soulseek,
+      a peer to peer file sharing network generally used for music.
     '';
   };
 }
