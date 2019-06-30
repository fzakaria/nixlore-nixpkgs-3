From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] manual: Add consul upgrade notes
Date: Sun, 30 Jun 2019 15:11:07 +0000
Message-ID: <63954.patch.9d17e5e77c6e@nixpkgs.nixlore.dev>
In-Reply-To: <63954@nixpkgs.nixlore.dev>
References: <63954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63954/commits/9d17e5e77c6e82dfd2870c9d5c9f514bf472b07e
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 3c0699b4b539..578d7db81876 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -284,6 +284,12 @@
       <literal>buildRustPackage</literal> may have to be updated as well.
     </para>
    </listitem>
+   <listitem>
+    <para>
+      The <literal>consul</literal> package was upgraded past version <literal>1.5</literal>,
+      so its deprecated legacy UI is no longer available.
+    </para>
+   </listitem>
    <listitem>
     <para>
       The default resample-method for PulseAudio has been changed from the upstream default <literal>speex-float-1</literal>
