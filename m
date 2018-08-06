From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 06 Aug 2018 18:19:39 +0000
Message-ID: <38698.rc207984955@nixpkgs.nixlore.dev>
In-Reply-To: <38698.patch.9a88df84997d@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev> <38698.patch.9a88df84997d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#discussion_r207984955
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -59,19 +100,123 @@ alice=>
> [...]
> +[nix-shell:~]$ sudo mv /var/lib/postgresql/* ...
> +</programlisting>
> +</para>
> +
> +<para>Finally, upgrade your <literal>configuration.nix</literal> to point the
> +<xref linkend="opt-services.postgresql.packages"/> option to point to the new
> +version of PostgreSQL; for example, <literal>postgresql10Packages</literal>.
> +Then start the new servce using <command>nixos-rebuild switch</command>. Note

Spelling: service.
