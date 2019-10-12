From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update to PR #64267, add missing release notes.
Date: Sat, 12 Oct 2019 20:29:09 +0000
Message-ID: <71056.patch.df208d14250d@nixpkgs.nixlore.dev>
In-Reply-To: <71056@nixpkgs.nixlore.dev>
References: <71056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71056/commits/df208d14250d84a0dc1a8c5b7b8df873fb606cbb
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a2555132e0afeded544e90cc3990fab0c63093a)
---
 nixos/doc/manual/release-notes/rl-1909.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 446597e74fe9..6016d5d76688 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -867,6 +867,12 @@
       in their docs.</link>
      </para>
     </listitem>
+    <listitem>
+     <para>
+      <literal>system.autoUpgrade.allowReboot</literal> triggers an automatic reboot if the kernel, its modules or the initrd is different to the booted system.
+      It is off by default.
+     </para>
+    </listitem>
   </itemizedlist>
  </section>
 </section>
