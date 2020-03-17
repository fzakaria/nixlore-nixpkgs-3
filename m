From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document postgresql upgrade
Date: Tue, 17 Mar 2020 19:17:04 +0000
Message-ID: <82739.rc393912762@nixpkgs.nixlore.dev>
In-Reply-To: <82739.rc393210680@nixpkgs.nixlore.dev>
References: <82739@nixpkgs.nixlore.dev> <82739.rc393210680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82739#discussion_r393912762
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.xml b/nixos/modules/services/databases/postgresql.xml
> @@ -63,25 +53,83 @@ Type "help" for help.
> [...]
> +   <listitem>
> +    <para>
> +     Change postgresql package in NixOS configuration to the one you were upgrading to, and change <literal>dataDir</literal> to the one you have migrated to. Rebuild NixOS. This should start new postgres using upgraded data directory.
> +    </para>
> +   </listitem>
> +   <listitem>
> +    <para>
> +     After upgrade you may want to <literal>ANALYZE</literal> new db.

For convenience, would you mind referencing the postgresql-manual about ANALYZE here?
