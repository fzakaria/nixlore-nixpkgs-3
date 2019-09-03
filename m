From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/81] nixos doc: generated refs to doc-support
Date: Tue, 03 Sep 2019 17:42:34 +0000
Message-ID: <68020.patch.d180ced43a6d@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/d180ced43a6d03034b4580bd256bd4ec8fcbecbe
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/configuration.xml | 2 +-
 nixos/doc/manual/manual.xml                      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/configuration/configuration.xml b/nixos/doc/manual/configuration/configuration.xml
index 0197eb9b3a23..b65e92e11145 100644
--- a/nixos/doc/manual/configuration/configuration.xml
+++ b/nixos/doc/manual/configuration/configuration.xml
@@ -18,7 +18,7 @@
  <xi:include href="networking.xml" />
  <xi:include href="linux-kernel.xml" />
  <xi:include href="matrix.xml" />
- <xi:include href="../generated/modules.xml" xpointer="xpointer(//section[@id='modules']/*)" />
+ <xi:include href="../doc-support/modules.xml" xpointer="xpointer(//section[@id='modules']/*)" />
  <xi:include href="profiles.xml" />
  <xi:include href="kubernetes.xml" />
 <!-- Apache; libvirtd virtualisation -->
diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index 9f7260b24954..127a66f40cba 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -5,7 +5,7 @@
       xml:id="book-nixos-manual">
  <info>
   <title>NixOS Manual</title>
-  <subtitle>Version <xi:include href="./generated/version" parse="text" />
+  <subtitle>Version <xi:include href="./doc-support/version" parse="text" />
   </subtitle>
  </info>
  <preface xml:id="preface">
@@ -32,7 +32,7 @@
  <xi:include href="development/development.xml" />
  <appendix xml:id="ch-options">
   <title>Configuration Options</title>
-  <xi:include href="./generated/options-db.xml"
+  <xi:include href="./doc-support/options-db.xml"
                 xpointer="configuration-variable-list" />
  </appendix>
  <xi:include href="release-notes/release-notes.xml" />
