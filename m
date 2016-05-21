From: "Wilhelm Schuster" <ws@wilhelm.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manual: Add note about commands that require root
Date: Sat, 21 May 2016 00:15:23 +0000
Message-ID: <15589.patch.ffb7bee33aa1@nixpkgs.nixlore.dev>
In-Reply-To: <15589@nixpkgs.nixlore.dev>
References: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589/commits/ffb7bee33aa12cc3b615a795a4671b9f51fa4f72
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/manual.xml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index ce1a5f5d50ac..42b2cf75a77a 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -26,6 +26,9 @@
     xlink:href="https://github.com/NixOS/nixpkgs/issues">NixOS’ GitHub
     issue tracker</link>.</para>
 
+    <note>Commands prefixed with <literal>#</literal> have to be run as
+    root, either requiring to login as root user or temporarily switching
+    to it using <literal>sudo</literal> for example.</note>
   </preface>
 
   <xi:include href="installation/installation.xml" />
