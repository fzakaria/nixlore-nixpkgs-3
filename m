From: "Rodney Lorrimar" <rlorrimar@ccg.murdoch.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-notes: add longview as a new service
Date: Thu, 26 Nov 2015 21:47:47 +0000
Message-ID: <11291.patch.27e621a60e35@nixpkgs.nixlore.dev>
In-Reply-To: <11291@nixpkgs.nixlore.dev>
References: <11291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11291/commits/27e621a60e35d781883a0bf62d53549289a62053
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-unstable.xml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-unstable.xml b/nixos/doc/manual/release-notes/rl-unstable.xml
index 97ac03a770f6..bed47a63a952 100644
--- a/nixos/doc/manual/release-notes/rl-unstable.xml
+++ b/nixos/doc/manual/release-notes/rl-unstable.xml
@@ -26,6 +26,13 @@ nixos.path = ./nixpkgs-unstable-2015-12-06/nixos;
 
 </itemizedlist>
 
+<para>The following new services were added since the last release:
+
+  <itemizedlist>
+    <listitem><para><literal>services/monitoring/longview.nix</literal></para></listitem>
+  </itemizedlist>
+</para>
+
 <para>When upgrading from a previous release, please be aware of the
 following incompatible changes:</para>
 
