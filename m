From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: New installer note on unattended installs
Date: Fri, 17 Aug 2018 08:03:46 +0000
Message-ID: <45215.patch.05d85a267fdc@nixpkgs.nixlore.dev>
In-Reply-To: <45215@nixpkgs.nixlore.dev>
References: <45215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45215/commits/05d85a267fdc825e26bfb426a799324783a951b4
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 6066d025adbf..6f8e0f613b19 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -326,10 +326,9 @@ Retype new UNIX password: ***
     </screen>
     <note>
      <para>
-      To prevent the password prompt, set
-      <code><xref linkend="opt-users.mutableUsers"/> = false;</code> in
-      <filename>configuration.nix</filename>, which allows unattended
-      installation necessary in automation.
+      For unattended installations, it is possible to use
+      <command>nixos-install --no-root-passwd</command>
+      in order to disable the password prompt entirely.
      </para>
     </note>
    </para>
