From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Fri, 14 Oct 2016 23:38:16 +0000
Message-ID: <13515.c253944540@nixpkgs.nixlore.dev>
In-Reply-To: <13515@nixpkgs.nixlore.dev>
References: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515#issuecomment-253944540
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some security announcements. :)

The following issues have been resolved in NixOS in unstable and 16.09. They remain potentially open on 16.03 and older. They will be released to 16.09 and unstable channels once Hydra's `tested` job passes for each channel.

### Fixes from September 22 (https://github.com/NixOS/nixpkgs/issues/18856)
- https://github.com/NixOS/nixpkgs/issues/18859 Tomcat 7.0.70 -> 7.0.72 
- https://github.com/NixOS/nixpkgs/issues/18860 php5: 5.6.25 -> 5.6.26
- https://github.com/NixOS/nixpkgs/issues/18874 nginxMainline: 1.11.3 -> 1.11.4
- https://github.com/NixOS/nixpkgs/issues/18875 openjdk7: 1.7.0-91 -> 1.7.0-111
- https://github.com/NixOS/nixpkgs/issues/18877 openvpn: 2.3.11 -> 2.3.12
- https://github.com/NixOS/nixpkgs/issues/18878 Drop JDK 1.6 and 1.7
- https://github.com/NixOS/nixpkgs/issues/18879 curl: 7.50.1 -> 7.50.3
- https://github.com/NixOS/nixpkgs/issues/18880 bind: 9.10.4 -> 9.10.4-P2 
- https://github.com/NixOS/nixpkgs/issues/18882 mariadb: 10.1.16 -> 10.1.17
- https://github.com/NixOS/nixpkgs/issues/18884 mysql55: 5.5.50 -> 5.5.52 
- https://github.com/NixOS/nixpkgs/issues/18899 ikiwiki: 3.20150614 -> 3.20160905
- https://github.com/NixOS/nixpkgs/issues/18900 mailman: 2.1.18 -> 2.1.23
- https://github.com/NixOS/nixpkgs/issues/18904 as31: Apply Debian patch for CVE-2012-0808
- https://github.com/NixOS/nixpkgs/issues/18905 ffmpeg: 2.8.7 -> 2.8.8
- https://github.com/NixOS/nixpkgs/issues/18908 jq: Fix CVE-2015-8863 and CVE-2016-4074
- https://github.com/NixOS/nixpkgs/commit/fc0f3ebb20c303c1b6812c465ade23709d61f7b0 / https://github.com/NixOS/nixpkgs/commit/55a1fb157a6406a716d1be34525b319eaf0a193c jansson: 2.7 -> 2.8
- https://github.com/NixOS/nixpkgs/issues/18909 flex: 2.6.0 -> 2.6.1
- https://github.com/NixOS/nixpkgs/issues/18910 lighttpd: 1.4.40 -> 1.4.41 
- https://github.com/NixOS/nixpkgs/issues/18916 monit: 5.10 -> 5.19.0
- https://github.com/NixOS/nixpkgs/issues/18919 fcgi: Patch to protect against stack smashing
- https://github.com/NixOS/nixpkgs/issues/18921 Spice: Upgrade all the spice packages
- https://github.com/NixOS/nixpkgs/issues/18911 giflib: 5.1.0 -> 5.1.4
- https://github.com/NixOS/nixpkgs/issues/18923 davfs2: 1.5.2 -> 1.5.3 
- https://github.com/NixOS/nixpkgs/issues/18924 mysql_jdbc: 5.1.38 -> 5.1.39 
- https://github.com/NixOS/nixpkgs/issues/18925 nettle: 3.1.1 -> 3.2
- https://github.com/NixOS/nixpkgs/commit/fa6c6dae76a84dbbededa9b1053e4a90243b673f / https://github.com/NixOS/nixpkgs/commit/e891f0d16d16d8918c7a60c3678e1f12e05a6f9a imagemagick: 6.9.5-2 -> 6.9.5-10
- https://github.com/NixOS/nixpkgs/issues/18927 owncloud: update minor versions, init 9.1.1
- https://github.com/NixOS/nixpkgs/commit/6244be2d0a07778b51eb4ff41f5ecefc187b54a8 / https://github.com/NixOS/nixpkgs/commit/a6f58636d25d27babe05efb5a3e10e6bdfca3ebe pcre: 8.38 -> 8.39
- https://github.com/NixOS/nixpkgs/issues/18931 libupnp: 1.6.19 -> 1.6.20 for CVE-2016-6255
- https://github.com/NixOS/nixpkgs/commit/ee8fed46974156e0a6f7e2e800ba824dbb347978 / https://github.com/NixOS/nixpkgs/commit/142ee90ef703d56de4e2d5ff1c4499e0597fa16d librsvg: 2.40.9 -> 2.40.16
- https://github.com/NixOS/nixpkgs/commit/072917ea5d94a3d52901a46a5c7702eb82e93a30 / https://github.com/NixOS/nixpkgs/commit/0ce6bbd1270776d20edc907b31eebe16274cb3b4 chromium: update to latest channel releases
- https://github.com/NixOS/nixpkgs/issues/18943 busybox: 1.23.2 -> 1.24.2
- https://github.com/NixOS/nixpkgs/issues/18949 openjpeg: 2.1.0 -> 2.1.1 for critical bugfixes and no ABI break
- https://github.com/NixOS/nixpkgs/issues/18951 lcms: fix cve-2013-4276
- https://github.com/NixOS/nixpkgs/issues/18954 / https://github.com/NixOS/nixpkgs/issues/18959 Update qemu (build without stack protection)
- https://github.com/NixOS/nixpkgs/issues/18965 webkitgtk: 2.12.4 -> 2.12.5
- https://github.com/NixOS/nixpkgs/issues/18966 file-roller: 3.20.2 -> 3.20.3
- https://github.com/NixOS/nixpkgs/issues/18967 mplayer: 1.1.1 -> 1.3.0
- https://github.com/NixOS/nixpkgs/issues/18968 libdwarf: 20121130 -> 20160613
- https://github.com/NixOS/nixpkgs/issues/18975 jdkdistro: remove oraclejdk6, not maintained anymore
- https://github.com/NixOS/nixpkgs/issues/18989 wordpress: 4.3.1 -> 4.6.1 + add a test
- https://github.com/NixOS/nixpkgs/issues/18994 mediawiki: 1.23.13 -> 1.27.1
- https://github.com/NixOS/nixpkgs/issues/18996 firebird: 2.5.2.26540-0 -> 2.5.6.27020-0
- https://github.com/NixOS/nixpkgs/issues/6962 apache-httpd: adding subservice moodle
- https://github.com/NixOS/nixpkgs/issues/16735 librsvg: 2.40.9 -> 2.40.16 (WIP)
- https://github.com/NixOS/nixpkgs/issues/19007 jasper: Apply patches for CVES
- https://github.com/NixOS/nixpkgs/commit/b5ab13a5ff147c0bb61a3222270691e8acea8b73 / https://github.com/NixOS/nixpkgs/commit/9ae2d387706b1eda07aa4952035faec88ed62b91 pidgin: 2.10.11 -> 2.11.0
- https://github.com/NixOS/nixpkgs/commit/d5adf2cc0bd4d1d436dd81f33a8503a6db8e1762 / https://github.com/NixOS/nixpkgs/commit/da5eb83903a1c00a25e18c70c73f6f00b6a73ee7  dhcp: 4.3.3 -> 4.3.4
- https://github.com/grahamc/nixpkgs/commit/527ec17dc976f6c7136b7e676628b76fb4b5a4d1 / https://github.com/NixOS/nixpkgs/commit/7767b1850680a0ec45f8528af244ea1af3e1f1a0 moodle: mark as broken
- https://github.com/NixOS/nixpkgs/commit/851efbb1f9c4692d086310703b57095f31cd7944 mesos: mark as broken
- https://github.com/NixOS/nixpkgs/commit/148417713361bce6d679ce2f1ebcc49dabc69457 openstack-neutron: mark as broken
- https://github.com/NixOS/nixpkgs/commit/f90e982321719d866d6e92e7c4e6f797ab872e60 redmine: mark as broken
- https://github.com/NixOS/nixpkgs/commit/41fbcc24001366eb2d446c467efb8b0223cad094 cryptopp: mark as broken
- https://github.com/NixOS/nixpkgs/commit/655017d5cac9a84ecdc221282631dd6ef3030f00 asterisk: mark as broken

### Fixes from September 29 (https://github.com/NixOS/nixpkgs/issues/19075)
- https://github.com/NixOS/nixpkgs/commit/e452ef563d38839f5aa4d8fba029375c76778df8 / https://github.com/NixOS/nixpkgs/commit/4c0b07ce1eb680f67cb28cf952ef14657779cf6a freerdp: Mark stable as broken

### Fixes from October 5 (https://github.com/NixOS/nixpkgs/issues/19253)
- https://github.com/NixOS/nixpkgs/commit/8b09ba32d3d42392480c9691f0964dfc934de730 Systemd fixes
- https://github.com/NixOS/nixpkgs/issues/19275 openjpeg: 2.1.1 -> 2.1.2 for CVE-2016-7163
- https://github.com/NixOS/nixpkgs/issues/19274 bash: fix CVE-2016-7543 in 16.09
- https://github.com/NixOS/nixpkgs/issues/19276 c-ares: 1.10.0 -> 1.12.0 for CVE-2016-5180
- https://github.com/NixOS/nixpkgs/issues/19297 openssh: apply patch to fix NEWKEYS null pointer deref

### Fixes from October 12 (https://github.com/NixOS/nixpkgs/issues/19481)
- https://github.com/NixOS/nixpkgs/commit/f75529944374c3f0569035cf7641222b7fd7e98f / https://github.com/NixOS/nixpkgs/commit/53612bb0f5511d1c1c4b27bcffc2484ea7c44b89 xorg: security fixes
- https://github.com/NixOS/nixpkgs/pull/19510 Nodejs: Upgrades for security patches
- https://github.com/NixOS/nixpkgs/issues/19511 mujs: 2016-02-22 -> 2016-09-21
- https://github.com/NixOS/nixpkgs/issues/19507 imagemagick: 6.9.5-10 -> 6.9.6-2 for CVEs (and other fixing from the subsequent breakage.)
- https://github.com/NixOS/nixpkgs/commit/4771ccd896e8355a025900d75a9c4b104d6439e1 / https://github.com/NixOS/nixpkgs/commit/9711bb0c8be6b53ad8931f9b5ef84759e0b7c864  graphicsmagick: apply patches to fix security issues 
- https://github.com/NixOS/nixpkgs/issues/19558 xen: 4.5.2 -> 4.5.5, drop old versions
