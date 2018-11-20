From: "Craig Younkins" <cyounkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix release notes XML para closing tag
Date: Tue, 20 Nov 2018 18:48:37 +0000
Message-ID: <50852.patch.a629f967f7cb@nixpkgs.nixlore.dev>
In-Reply-To: <50852@nixpkgs.nixlore.dev>
References: <50852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50852/commits/a629f967f7cbb0913bf0a2b0f7f0a506a7a10836
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 9ef5d01c5a95..ceb26ba5affe 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -21,7 +21,7 @@
    <listitem>
     <para>
     The default Python 3 interpreter is now CPython 3.7 instead of CPython 3.6.
-    <para />
+    </para>
    </listitem>
   </itemizedlist>
  </section>
