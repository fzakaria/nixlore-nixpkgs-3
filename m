From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] Sort stuff
Date: Mon, 02 Mar 2015 08:17:01 +0000
Message-ID: <6626.patch.9bc67924f043@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/9bc67924f0433be62f41fd6dfb6ade2c4b7c6de7
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4df1ca0875ffa3f46be745ebff0c215600e3c3f6)
---
 nixos/doc/manual/release-notes/rl-1412.xml | 122 ++++++++++-----------
 1 file changed, 61 insertions(+), 61 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1412.xml b/nixos/doc/manual/release-notes/rl-1412.xml
index 6ae215b4e3af..09c3d27399f9 100644
--- a/nixos/doc/manual/release-notes/rl-1412.xml
+++ b/nixos/doc/manual/release-notes/rl-1412.xml
@@ -37,67 +37,67 @@ omitted, they are allocated dynamically.</para></listitem>
 <para>Following new services were added since the last release:
 
 <itemizedlist>
-<listitem><para>parallels-guest</para></listitem>
-<listitem><para>docker</para></listitem>
-<listitem><para>lxc</para></listitem>
-<listitem><para>openvswitch</para></listitem>
-<listitem><para>fluxbox</para></listitem>
-<listitem><para>bspwm</para></listitem>
-<listitem><para>gdm</para></listitem>
-<listitem><para>fcgiwrap</para></listitem>
-<listitem><para>peerflix</para></listitem>
-<listitem><para>fail2ban</para></listitem>
-<listitem><para>chronos</para></listitem>
-<listitem><para>znc</para></listitem>
-<listitem><para>unifi</para></listitem>
-<listitem><para>teamspeak3</para></listitem>
-<listitem><para>strongswan</para></listitem>
-<listitem><para>seeks</para></listitem>
-<listitem><para>radicale</para></listitem>
-<listitem><para>prosody</para></listitem>
-<listitem><para>polipo</para></listitem>
-<listitem><para>openntpd</para></listitem>
-<listitem><para>nsd</para></listitem>
-<listitem><para>mailpile</para></listitem>
-<listitem><para>i2pd</para></listitem>
-<listitem><para>dnscrypt-proxy</para></listitem>
-<listitem><para>consul</para></listitem>
-<listitem><para>atftpd</para></listitem>
-<listitem><para>scollector</para></listitem>
-<listitem><para>collectd</para></listitem>
-<listitem><para>bosun</para></listitem>
-<listitem><para>riemann</para></listitem>
-<listitem><para>zookeeper</para></listitem>
-<listitem><para>uhub</para></listitem>
-<listitem><para>siproxd</para></listitem>
-<listitem><para>redmine</para></listitem>
-<listitem><para>phd</para></listitem>
-<listitem><para>mesos</para></listitem>
-<listitem><para>gitlab</para></listitem>
-<listitem><para>gitolite</para></listitem>
-<listitem><para>etcd</para></listitem>
-<listitem><para>docker-registry</para></listitem>
-<listitem><para>cpuminer-cryptonight</para></listitem>
-<listitem><para>thermald</para></listitem>
-<listitem><para>mlmmj</para></listitem>
-<listitem><para>tcsd</para></listitem>
-<listitem><para>gnome3.seahorse</para></listitem>
-<listitem><para>gnome3.gvfs</para></listitem>
-<listitem><para>gnome3.gnome-online-miners</para></listitem>
-<listitem><para>gnome3.gnome-documents</para></listitem>
-<listitem><para>geoclue2</para></listitem>
-<listitem><para>opentsdb</para></listitem>
-<listitem><para>neo4j</para></listitem>
-<listitem><para>monetdb</para></listitem>
-<listitem><para>influxdb</para></listitem>
-<listitem><para>hbase</para></listitem>
-<listitem><para>torque/mrom</para></listitem>
-<listitem><para>torque/server</para></listitem>
-<listitem><para>kubernetes</para></listitem>
-<listitem><para>fleet</para></listitem>
-<listitem><para>crashplan</para></listitem>
-<listitem><para>mopidy</para></listitem>
-<listitem><para>liquidsoap</para></listitem>
+<listitem><para><literal>atftpd</literal></para></listitem>
+<listitem><para><literal>bosun</literal></para></listitem>
+<listitem><para><literal>bspwm</literal></para></listitem>
+<listitem><para><literal>chronos</literal></para></listitem>
+<listitem><para><literal>collectd</literal></para></listitem>
+<listitem><para><literal>consul</literal></para></listitem>
+<listitem><para><literal>cpuminer-cryptonight</literal></para></listitem>
+<listitem><para><literal>crashplan</literal></para></listitem>
+<listitem><para><literal>dnscrypt-proxy</literal></para></listitem>
+<listitem><para><literal>docker-registry</literal></para></listitem>
+<listitem><para><literal>docker</literal></para></listitem>
+<listitem><para><literal>etcd</literal></para></listitem>
+<listitem><para><literal>fail2ban</literal></para></listitem>
+<listitem><para><literal>fcgiwrap</literal></para></listitem>
+<listitem><para><literal>fleet</literal></para></listitem>
+<listitem><para><literal>fluxbox</literal></para></listitem>
+<listitem><para><literal>gdm</literal></para></listitem>
+<listitem><para><literal>geoclue2</literal></para></listitem>
+<listitem><para><literal>gitlab</literal></para></listitem>
+<listitem><para><literal>gitolite</literal></para></listitem>
+<listitem><para><literal>gnome3.gnome-documents</literal></para></listitem>
+<listitem><para><literal>gnome3.gnome-online-miners</literal></para></listitem>
+<listitem><para><literal>gnome3.gvfs</literal></para></listitem>
+<listitem><para><literal>gnome3.seahorse</literal></para></listitem>
+<listitem><para><literal>hbase</literal></para></listitem>
+<listitem><para><literal>i2pd</literal></para></listitem>
+<listitem><para><literal>influxdb</literal></para></listitem>
+<listitem><para><literal>kubernetes</literal></para></listitem>
+<listitem><para><literal>liquidsoap</literal></para></listitem>
+<listitem><para><literal>lxc</literal></para></listitem>
+<listitem><para><literal>mailpile</literal></para></listitem>
+<listitem><para><literal>mesos</literal></para></listitem>
+<listitem><para><literal>mlmmj</literal></para></listitem>
+<listitem><para><literal>monetdb</literal></para></listitem>
+<listitem><para><literal>mopidy</literal></para></listitem>
+<listitem><para><literal>neo4j</literal></para></listitem>
+<listitem><para><literal>nsd</literal></para></listitem>
+<listitem><para><literal>openntpd</literal></para></listitem>
+<listitem><para><literal>opentsdb</literal></para></listitem>
+<listitem><para><literal>openvswitch</literal></para></listitem>
+<listitem><para><literal>parallels-guest</literal></para></listitem>
+<listitem><para><literal>peerflix</literal></para></listitem>
+<listitem><para><literal>phd</literal></para></listitem>
+<listitem><para><literal>polipo</literal></para></listitem>
+<listitem><para><literal>prosody</literal></para></listitem>
+<listitem><para><literal>radicale</literal></para></listitem>
+<listitem><para><literal>redmine</literal></para></listitem>
+<listitem><para><literal>riemann</literal></para></listitem>
+<listitem><para><literal>scollector</literal></para></listitem>
+<listitem><para><literal>seeks</literal></para></listitem>
+<listitem><para><literal>siproxd</literal></para></listitem>
+<listitem><para><literal>strongswan</literal></para></listitem>
+<listitem><para><literal>tcsd</literal></para></listitem>
+<listitem><para><literal>teamspeak3</literal></para></listitem>
+<listitem><para><literal>thermald</literal></para></listitem>
+<listitem><para><literal>torque/mrom</literal></para></listitem>
+<listitem><para><literal>torque/server</literal></para></listitem>
+<listitem><para><literal>uhub</literal></para></listitem>
+<listitem><para><literal>unifi</literal></para></listitem>
+<listitem><para><literal>znc</literal></para></listitem>
+<listitem><para><literal>zookeeper</literal></para></listitem>
 </itemizedlist>
 </para>
 
