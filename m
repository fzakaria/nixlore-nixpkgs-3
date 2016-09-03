From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrap paragraph in <para> tag
Date: Sat, 03 Sep 2016 06:46:35 +0000
Message-ID: <18245.patch.6035af738688@nixpkgs.nixlore.dev>
In-Reply-To: <18245@nixpkgs.nixlore.dev>
References: <18245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18245/commits/6035af73868822eb2a10ee8e9e4630336a3f92ff
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/network-manager.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/network-manager.xml b/nixos/doc/manual/configuration/network-manager.xml
index af0bbac4929e..dafbcfcb1e5b 100644
--- a/nixos/doc/manual/configuration/network-manager.xml
+++ b/nixos/doc/manual/configuration/network-manager.xml
@@ -24,10 +24,10 @@ users.extraUsers.youruser.extraGroups = [ "networkmanager" ];
 </programlisting>
 </para>
 
-NetworkManager is controlled using either <command>nmcli</command> or
+<para>NetworkManager is controlled using either <command>nmcli</command> or
 <command>nmtui</command> (curses-based terminal user interface). See their
 manual pages for details on their usage. Some desktop environments (GNOME, KDE)
-have their own configuration tools for NetworkManager.
+have their own configuration tools for NetworkManager.</para>
 
 <note><para><code>networking.networkmanager</code> and
 <code>networking.wireless</code> (WPA Supplicant) cannot be enabled at the same
