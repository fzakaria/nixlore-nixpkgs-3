From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Changing pushbulte get-started to URL
Date: Thu, 04 Jul 2019 15:54:10 +0000
Message-ID: <64306.patch.7583740265ce@nixpkgs.nixlore.dev>
In-Reply-To: <64306@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306/commits/7583740265ceaf233a3d5d4872dca69e6f2bbf8e
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index eba87ed11b98..e78f42df184f 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -563,8 +563,8 @@ in
         description = ''
           Pushbullet access token.
           This grants full access to your account -- protect it accordingly!
-          &#60;https://www.pushbullet.com/get-started&#62;
-          &#60;https://www.pushbullet.com/account&#62;
+          <link xlink:href="https://www.pushbullet.com/get-started"/>
+          <link xlink:href="https://www.pushbullet.com/account"/>
           NOTICE: Filling your access token in here will make it world-readable
           for any user on the system.
         '';
@@ -575,7 +575,7 @@ in
         default = null;
         description = ''
           Pushbullet channel tag for push notification feeds that can be subscribed to.
-          &#60;https://www.pushbullet.com/my-channel&#62;
+          <literal>https://www.pushbullet.com/my-channel</literal>
           If not defined, push notifications will instead be sent to all devices
           associated with the account specified by the access token.
         '';
