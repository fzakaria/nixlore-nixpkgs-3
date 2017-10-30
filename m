From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: remove doc note about restarting nginx
Date: Mon, 30 Oct 2017 17:53:04 +0000
Message-ID: <30989.patch.0581038e8e75@nixpkgs.nixlore.dev>
In-Reply-To: <30989@nixpkgs.nixlore.dev>
References: <30989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30989/commits/0581038e8e757f05dc1f75df52e7d0c79acea3fc
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussion from #30945 indicates that it is no longer true that you have
to restart nginx.
---
 nixos/modules/security/acme.xml | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/security/acme.xml b/nixos/modules/security/acme.xml
index 823806f4641b..6130ed82ed38 100644
--- a/nixos/modules/security/acme.xml
+++ b/nixos/modules/security/acme.xml
@@ -89,8 +89,5 @@ services.nginx = {
   };
 }
 </programlisting>
-
-<para>At the moment you still have to restart Nginx after the ACME
-certs arrive.</para>
 </section>
 </chapter>
