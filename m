From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manual: rename user added to networkmanager from "youruser" to "alice"
Date: Fri, 29 Jun 2018 23:11:00 +0000
Message-ID: <42792.patch.192179b875cf@nixpkgs.nixlore.dev>
In-Reply-To: <42792@nixpkgs.nixlore.dev>
References: <42792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42792/commits/192179b875cfa28b859e9df21b8a370bab2b3296
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be consistent with the rest of the manual

Reported-By: Cedric Shahabi <cedric.shahabi@gmail.com>
(cherry picked from commit 329983f6c72bf5acf68cdfd29bf1a9dac7050968)
---
 nixos/doc/manual/configuration/network-manager.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
index 0c5216006185..132fe9b87cee 100644
--- a/nixos/doc/manual/configuration/network-manager.xml
+++ b/nixos/doc/manual/configuration/network-manager.xml
@@ -19,7 +19,7 @@ networking.networkmanager.enable = true;
   All users that should have permission to change network settings must belong
   to the <code>networkmanager</code> group:
 <programlisting>
-users.users.youruser.extraGroups = [ "networkmanager" ];
+users.users.alice.extraGroups = [ "networkmanager" ];
 </programlisting>
  </para>
 
