From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: fix build
Date: Sat, 02 Mar 2019 10:42:15 +0000
Message-ID: <56685.patch.b01302b85e57@nixpkgs.nixlore.dev>
In-Reply-To: <56685@nixpkgs.nixlore.dev>
References: <56685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56685/commits/b01302b85e578ce4f684cedbc565022f8b1422dd
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/man-nixos-rebuild.xml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index cc223ff1a32f..654b5f4b2840 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -201,6 +201,7 @@ $ nix-build /path/to/nixpkgs/nixos -A system
         Opens <filename>configuration.nix</filename> in the default editor.
       </para>
      </listitem>
+    </varlistentry>
     <varlistentry>
      <term>
       <option>build-vm</option>
