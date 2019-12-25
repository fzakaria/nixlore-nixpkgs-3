From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: fixing links for awstats release note
Date: Wed, 25 Dec 2019 15:20:55 +0000
Message-ID: <76500.patch.64dcbba9229e@nixpkgs.nixlore.dev>
In-Reply-To: <76500@nixpkgs.nixlore.dev>
References: <76500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76500/commits/64dcbba9229eecc937510ca597bbc412845c77de
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linkend` attribute needs to point to an option.
---
 nixos/doc/manual/release-notes/rl-2003.xml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 10ba1c180f6f..d54d2cd87aee 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -317,13 +317,13 @@ services.xserver.displayManager.defaultSession = "xfce+icewm";
    </listitem>
    <listitem>
     <para>
-     The <link linkend="opt-services.awstats">awstats</link> module has been rewritten
+     The <link linkend="opt-services.awstats.enable">awstats</link> module has been rewritten
      to serve stats via static html pages, updated on a timer, over <link linkend="opt-services.nginx.virtualHosts">nginx</link>,
-     instead of dynamic cgi pages over <link linkend="opt-services.httpd">apache</link>.
+     instead of dynamic cgi pages over <link linkend="opt-services.httpd.enable">apache</link>.
     </para>
     <para>
      Minor changes will be required to migrate existing configurations. Details of the
-     required changes can seen by looking through the <link linkend="opt-services.awstats">awstats</link>
+     required changes can seen by looking through the <link linkend="opt-services.awstats.enable">awstats</link>
      module.
     </para>
    </listitem>
