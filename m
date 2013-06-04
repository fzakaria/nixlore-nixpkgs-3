From: "Malcolm Matalka" <mmatalka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix up the description a bit
Date: Tue, 04 Jun 2013 02:13:43 +0000
Message-ID: <587.patch.1a282dcae614@nixpkgs.nixlore.dev>
In-Reply-To: <587@nixpkgs.nixlore.dev>
References: <587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587/commits/1a282dcae6140240fb0c72330b959a487f74f4e0
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/riak/1.3.1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/riak/1.3.1.nix b/pkgs/servers/nosql/riak/1.3.1.nix
index 388f97e5394e..f3b5033137ed 100644
--- a/pkgs/servers/nosql/riak/1.3.1.nix
+++ b/pkgs/servers/nosql/riak/1.3.1.nix
@@ -52,9 +52,9 @@ stdenv.mkDerivation rec {
     maintainers = stdenv.lib.maintainers.orbitz;
     description = "Dynamo inspired NoSQL DB by Basho";
     longDescription = ''
-      This reworks how the riak and riak-admin scripts work.  Rather
-      than the scripts using their own location to determine where the
-      data, log, and etc directories should live, the scripts expect
+      This patches the riak and riak-admin scripts to work better in Nix.
+      Rather than the scripts using their own location to determine where
+      the data, log, and etc directories should live, the scripts expect
       RIAK_DATA_DIR, RIAK_LOG_DIR, and RIAK_ETC_DIR to be defined
       and use those.
     ''
