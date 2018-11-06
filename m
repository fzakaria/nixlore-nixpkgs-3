From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Fixed typo in docker-container
Date: Tue, 06 Nov 2018 12:10:40 +0000
Message-ID: <49821.patch.c7e3f19fc245@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/c7e3f19fc245749f99838b18fa7640e479c1b475
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: DIzFer <david@izquierdofernandez.com>
---
 nixos/doc/manual/configuration/profiles/docker-container.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/profiles/docker-container.xml b/nixos/doc/manual/configuration/profiles/docker-container.xml
index 35c0b5ef70b0..43490682a348 100644
--- a/nixos/doc/manual/configuration/profiles/docker-container.xml
+++ b/nixos/doc/manual/configuration/profiles/docker-container.xml
@@ -8,7 +8,7 @@
  <para>
   This is the profile from which the Docker images are generated. It prepares a
   working system by importing the <link linkend="sec-profile-minimal">Minimal</link> and
-  <link linkend="sec-profile-clone-config">Clone Config</link> profiles, and setting appropiate
+  <link linkend="sec-profile-clone-config">Clone Config</link> profiles, and setting appropriate
   configutation options that are useful inside a container context, like
   <xref linkend="opt-boot.isContainer"/>.
  </para>
