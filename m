From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] Second typo in docker-container
Date: Tue, 06 Nov 2018 12:10:41 +0000
Message-ID: <49821.patch.dbd1a5f21618@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/dbd1a5f2161855f98cf8e9703df66e8b47dea0dd
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: DIzFer <david@izquierdofernandez.com>
---
 nixos/doc/manual/configuration/profiles/docker-container.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/profiles/docker-container.xml b/nixos/doc/manual/configuration/profiles/docker-container.xml
index 43490682a348..bf962442ccef 100644
--- a/nixos/doc/manual/configuration/profiles/docker-container.xml
+++ b/nixos/doc/manual/configuration/profiles/docker-container.xml
@@ -9,7 +9,7 @@
   This is the profile from which the Docker images are generated. It prepares a
   working system by importing the <link linkend="sec-profile-minimal">Minimal</link> and
   <link linkend="sec-profile-clone-config">Clone Config</link> profiles, and setting appropriate
-  configutation options that are useful inside a container context, like
+  configuration options that are useful inside a container context, like
   <xref linkend="opt-boot.isContainer"/>.
  </para>
 </section>
