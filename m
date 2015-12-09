From: =?utf-8?q?Ga=C3=ABtan_Andr=C3=A9?= <g.andre@adveez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos-manual: fix grammar
Date: Wed, 09 Dec 2015 16:11:51 +0000
Message-ID: <11575.patch.94ad6e44448d@nixpkgs.nixlore.dev>
In-Reply-To: <11575@nixpkgs.nixlore.dev>
References: <11575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11575/commits/94ad6e44448db1037deec9134eb64f050668c3fa
X-GitHub-Login: rvlander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/administration/declarative-containers.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/administration/declarative-containers.xml b/nixos/doc/manual/administration/declarative-containers.xml
index dccc8b0cb0d8..f3f65edcec2a 100644
--- a/nixos/doc/manual/administration/declarative-containers.xml
+++ b/nixos/doc/manual/administration/declarative-containers.xml
@@ -23,7 +23,7 @@ containers.database =
 
 If you run <literal>nixos-rebuild switch</literal>, the container will
 be built. If the container was already running, it will be
-updated in place, without rebooting. Container can be configured to
+updated in place, without rebooting. The container can be configured to
 start automatically by setting <literal>containers.database.autoStart = true</literal>
 in its configuration.</para>
 
