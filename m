From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/31] release-notes: note addition of ELPA and MELPA packages
Date: Tue, 15 Dec 2015 18:41:52 +0000
Message-ID: <11750.patch.dd89ee1c3b02@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/dd89ee1c3b02a638881476df43cddf2976e78c4c
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-unstable.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-unstable.xml b/nixos/doc/manual/release-notes/rl-unstable.xml
index 03eed914e278..1b8efe8770e4 100644
--- a/nixos/doc/manual/release-notes/rl-unstable.xml
+++ b/nixos/doc/manual/release-notes/rl-unstable.xml
@@ -121,6 +121,12 @@ nginx.override {
     allowing to enable the combination again.
     </para>
   </listitem>
+
+  <listitem>
+    <para><literal>emacsPackagesNg</literal> now contains all packages
+    from the ELPA, MELPA, and MELPA Stable repositories.
+    </para>
+  </listitem>
 </itemizedlist>
 
 </section>
