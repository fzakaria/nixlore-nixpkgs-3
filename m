From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/61] nixos/manual: add more postgresql modules to 18.09 release notes
Date: Tue, 10 Apr 2018 18:24:24 +0000
Message-ID: <38698.patch.c2e3535cb530@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/c2e3535cb530f43f448692466b269f8659b8382b
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 nixos/doc/manual/release-notes/rl-1809.xml | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
index 6006ba9760be..b8db03ca8ad1 100644
--- a/nixos/doc/manual/release-notes/rl-1809.xml
+++ b/nixos/doc/manual/release-notes/rl-1809.xml
@@ -27,8 +27,11 @@
        compiled and checked continuously. This means you can now use extensions
        like plv8 with any PostgreSQL version without compiling anything.
        Extensions expressions are easier to write, and new extensions are
-       available: <literal>cstore_fdw</literal>, <literal>pg_cron</literal>,
-       <literal>postgres-hll</literal>, and <literal>postgres-topn</literal>.
+       available: <literal>pg_cron</literal>, <literal>postgres-hll</literal>,
+       <literal>postgres-topn</literal>, <literal>pg_journal</literal>,
+       <literal>pg_jobmon</literal>, <literal>pg_partman</literal>,
+       and <literal>citus</literal>. (Almost all existing extensions have seen
+       version updates, as well.)
      </para>
      <para>
        NixOS 18.09 is the last release that will offer PostgreSQL 9.3 as a
