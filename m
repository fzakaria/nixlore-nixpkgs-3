From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 06 Aug 2018 18:00:48 +0000
Message-ID: <38698.rc207979498@nixpkgs.nixlore.dev>
In-Reply-To: <38698.patch.c2e3535cb530@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev> <38698.patch.c2e3535cb530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#discussion_r207979498
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
> @@ -18,6 +18,30 @@
> [...]
> +       much easier to use. Extensions are always built against the correct
> +       version of the server without overrides. Server versions are exposed as
> +       "sets" of packages along with their compatible extensions, which are all
> +       compiled and checked continuously. This means you can now use extensions
> +       like plv8 with any PostgreSQL version without compiling anything.
> +       Extensions expressions are easier to write, and new extensions are
> +       available: <literal>cstore_fdw</literal>, <literal>pg_cron</literal>,
> +       <literal>postgres-hll</literal>, and <literal>postgres-topn</literal>.

Maybe also add `pg_journal` here.
