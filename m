From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: 10.3.22 -> 10.4.12
Date: Tue, 05 May 2020 10:38:42 +0000
Message-ID: <86900.rc420014623@nixpkgs.nixlore.dev>
In-Reply-To: <86900.patch.a4c7e0f502be@nixpkgs.nixlore.dev>
References: <86900@nixpkgs.nixlore.dev> <86900.patch.a4c7e0f502be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86900#discussion_r420014623
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -61,6 +61,16 @@
>        This is to make it possible to use <literal>podman</literal> instead of <literal>docker</literal>.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +      MariaDB updated to 10.4 and plugin MariaDB Galera to 26.4.

```suggestion
      MariaDB has been updated to 10.4, MariaDB Galera to 26.4.
```
