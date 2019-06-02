From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] doc: fix passthru.updateScript help command
Date: Sun, 02 Jun 2019 06:22:15 +0000
Message-ID: <62478.patch.ea3ed0c3ae6a@nixpkgs.nixlore.dev>
In-Reply-To: <62478@nixpkgs.nixlore.dev>
References: <62478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62478/commits/ea3ed0c3ae6a2f987910b53cfdbad06cb220aa26
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 00d1ec870988..da72086640fe 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -715,13 +715,7 @@ passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ]
      </para>
      <para>
       For information about how to run the updates, execute
-      <cmdsynopsis>
-       <command>nix-shell</command> 
-       <arg>
-        maintainers/scripts/update.nix
-       </arg>
-      </cmdsynopsis>
-      .
+      <command>nix-shell maintainers/scripts/update.nix</command>.
      </para>
     </listitem>
    </varlistentry>
