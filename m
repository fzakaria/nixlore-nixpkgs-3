From: "Lorenzo" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xautolock: improve doc of time parameer
Date: Sat, 09 Feb 2019 19:47:17 +0000
Message-ID: <55491.patch.1dca9d763ca7@nixpkgs.nixlore.dev>
In-Reply-To: <55491@nixpkgs.nixlore.dev>
References: <55491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55491/commits/1dca9d763ca7f36fda629011e3788fe42bfeaada
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specify that the `time` parameter expresses minutes.
---
 nixos/modules/services/x11/xautolock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
index a614559970e9..cbe000058dc6 100644
--- a/nixos/modules/services/x11/xautolock.nix
+++ b/nixos/modules/services/x11/xautolock.nix
@@ -21,7 +21,7 @@ in
           type = types.int;
 
           description = ''
-            Idle time to wait until xautolock locks the computer.
+            Idle time (in minutes) to wait until xautolock locks the computer.
           '';
         };
 
