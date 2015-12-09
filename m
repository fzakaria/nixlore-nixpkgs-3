From: =?utf-8?q?Ga=C3=ABtan_Andr=C3=A9?= <g.andre@adveez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos-manual: develop autoStart option for containers
Date: Wed, 09 Dec 2015 16:11:50 +0000
Message-ID: <11575.patch.b8495e4a0485@nixpkgs.nixlore.dev>
In-Reply-To: <11575@nixpkgs.nixlore.dev>
References: <11575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11575/commits/b8495e4a0485cc9421d8a19dd6a32c0dfdb55bfb
X-GitHub-Login: rvlander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/administration/declarative-containers.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/administration/declarative-containers.xml b/nixos/doc/manual/administration/declarative-containers.xml
index 253be80b9c4d..dccc8b0cb0d8 100644
--- a/nixos/doc/manual/administration/declarative-containers.xml
+++ b/nixos/doc/manual/administration/declarative-containers.xml
@@ -24,7 +24,7 @@ containers.database =
 If you run <literal>nixos-rebuild switch</literal>, the container will
 be built. If the container was already running, it will be
 updated in place, without rebooting. Container can be configured to
-start automatically by setting <literal>autoStart = true</literal>
+start automatically by setting <literal>containers.database.autoStart = true</literal>
 in its configuration.</para>
 
 <para>By default, declarative containers share the network namespace
