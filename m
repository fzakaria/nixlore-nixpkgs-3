From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add missing semicolon to weechat example
Date: Mon, 23 Jul 2018 09:41:02 +0000
Message-ID: <44003.patch.227fae967389@nixpkgs.nixlore.dev>
In-Reply-To: <44003@nixpkgs.nixlore.dev>
References: <44003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44003/commits/227fae9673890bde0fe9acd818aba1a35317a92e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/package-notes.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/package-notes.xml b/doc/package-notes.xml
index a6347bfdebaf..68d8f18e75ac 100644
--- a/doc/package-notes.xml
+++ b/doc/package-notes.xml
@@ -689,7 +689,7 @@ overrides = super: self: rec {
     plugins = with availablePlugins; [
             (python.withPackages (ps: with ps; [ pycrypto python-dbus ]))
         ];
-    }
+    };
 }
 </programlisting>
   </para>
