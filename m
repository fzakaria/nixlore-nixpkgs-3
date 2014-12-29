From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] nixos/doc release notes: mention intel GPU driver
Date: Mon, 29 Dec 2014 00:26:27 +0000
Message-ID: <5496.patch.e0c810dd028c@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/e0c810dd028c51ce6b308b3a45e3995284a14bea
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3865ab9e6901a529fbb480599c94f4a04d93c71d)
---
 nixos/doc/manual/release-notes/rl-1412.xml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1412.xml b/nixos/doc/manual/release-notes/rl-1412.xml
index 7bb8536aafee..1a5c1d199c69 100644
--- a/nixos/doc/manual/release-notes/rl-1412.xml
+++ b/nixos/doc/manual/release-notes/rl-1412.xml
@@ -167,6 +167,9 @@ xlink:href="https://en.wikipedia.org/wiki/List_of_tz_database_time_zones"/>.</pa
 the ability to connect to sessions created by older versions of
 screen.</para></listitem>
 
+<listitem><para>The intel GPU driver was updated to 3-prerelease version (which most distros use),
+and it supports DRI3 now.</para></listitem>
+
 </itemizedlist>
 
 </para>
