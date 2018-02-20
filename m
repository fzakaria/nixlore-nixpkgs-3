From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notice looks less displaced, one paragraph before
Date: Tue, 20 Feb 2018 02:34:15 +0000
Message-ID: <35210.patch.a1647ffc9179@nixpkgs.nixlore.dev>
In-Reply-To: <35210@nixpkgs.nixlore.dev>
References: <35210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35210/commits/a1647ffc91792d5dae9eef43090d621b0dde8966
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 659b8aa355f0..2a5d1fc3ce8d 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -275,11 +275,6 @@ Enter new UNIX password: ***
 Retype new UNIX password: ***
 </screen>
 
-    </para>
-
-  </listitem>
-
-  <listitem>
     <note>
       <para>
         To prevent the password prompt, set <code>users.mutableUsers = false;</code> in
@@ -287,6 +282,12 @@ Retype new UNIX password: ***
         necessary in automation.
       </para>
     </note>
+
+    </para>
+
+  </listitem>
+
+  <listitem>
     <para>If everything went well:
 
 <screen>
