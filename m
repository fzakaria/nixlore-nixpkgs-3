From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] A full sentence!
Date: Tue, 26 Apr 2016 09:01:02 +0000
Message-ID: <14995.patch.117f3e606c77@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/117f3e606c7742d8d65f553d25a30a7a2170439d
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 19ca29d853e4..1f08e42d7201 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -118,7 +118,7 @@ in
     flyingcircus.system_state = system_state;
 
     users.motd = ''
-        Welcome to the Flying Circus
+        Welcome to the Flying Circus!
 
         Support:   support@flyingcircus.io or +49 345 219401-0
         Status:    http://status.flyingcircus.io/
