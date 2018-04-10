From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 60/61] postgresql: add doc section id module-services-postgres-new-extensions
Date: Tue, 10 Apr 2018 18:24:30 +0000
Message-ID: <38698.patch.9a88df84997d@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/9a88df84997d0c6ba57132156ac5f22496535c1d
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
index a0dbc163edcd..9e021691ddac 100644
--- a/nixos/modules/services/databases/postgresql.xml
+++ b/nixos/modules/services/databases/postgresql.xml
@@ -214,7 +214,7 @@ linkend="opt-services.postgresql.enable">here</link>.</para>
 
 </section>
 
-<section><title>Authoring new extensions</title>
+<section xml:id="module-services-postgres-new-extensions"><title>Authoring new extensions</title>
 
 <para>FIXME: document how to write an extension</para>
 
