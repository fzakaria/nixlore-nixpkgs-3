From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] nixos/doc/manual/release-notes/rl-1412.xml: document change of default time zone
Date: Sat, 17 Jan 2015 10:39:06 +0000
Message-ID: <5811.patch.839bf37647a4@nixpkgs.nixlore.dev>
In-Reply-To: <5811@nixpkgs.nixlore.dev>
References: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811/commits/839bf37647a4f544bb1b610cc52373c81e71d21e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/5332
(cherry picked from commit 60f21f983f1c354283a3b5af39bbe173b83dd22c)
---
 nixos/doc/manual/release-notes/rl-1412.xml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1412.xml b/nixos/doc/manual/release-notes/rl-1412.xml
index 35115f900c14..eca8ff466743 100644
--- a/nixos/doc/manual/release-notes/rl-1412.xml
+++ b/nixos/doc/manual/release-notes/rl-1412.xml
@@ -35,6 +35,14 @@ services.httpd.package = pkgs.apacheHttpd_2_2;
 
   <listitem><para>GNOME 3.10 support has been dropped. The default GNOME version is now 3.12.</para></listitem>
 
+  <listitem><para>The system-wide default timezone for NixOS installations
+  changed from <literal>CET</literal> to <literal>UTC</literal>. To choose
+  a different timezone for your system, configure
+  <literal>time.timeZone</literal> in
+  <literal>configuration.nix</literal>. A fairly complete list of possible
+  values for that setting is available at <link
+  xlink:href="https://en.wikipedia.org/wiki/List_of_tz_database_time_zones"/>.</para></listitem>
+
 </itemizedlist>
 
 </para>
