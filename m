From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix passthru.updateScript help command
Date: Fri, 02 Aug 2019 14:07:02 +0000
Message-ID: <65790.patch.1acb2510a1d6@nixpkgs.nixlore.dev>
In-Reply-To: <65790@nixpkgs.nixlore.dev>
References: <65790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65790/commits/1acb2510a1d637546c3725fd55e3c8dc2bb0b5a9
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d18f4bfb53a930f03897f5e3701181f0745df99a)
Reason: Should be fixed in stable too.
---
 doc/stdenv.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 12441d5467fc..ad15118a7a7f 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -704,7 +704,7 @@ passthru.updateScript = [ ../../update.sh pname "--requested-release=unstable" ]
 
      <para>
       For information about how to run the updates, execute
-      <cmdsynopsis><command>nix-shell</command> <arg>maintainers/scripts/update.nix</arg></cmdsynopsis>.
+      <command>nix-shell maintainers/scripts/update.nix</command>.
      </para>
     </listitem>
    </varlistentry>
