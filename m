From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 02 Jul 2017 12:16:12 +0000
Message-ID: <25955.rc125181815@nixpkgs.nixlore.dev>
In-Reply-To: <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev> <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#discussion_r125181815
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -243,5 +243,218 @@ set of packages.
> [...]
> +    </screen>
> +
> +    <para>
> +      <literal>postBuild</literal> tells Nixpkgs to run a command after building
> +      the environment. In this case, <literal>install-info</literal> adds the
> +      installed info pages to <literal>dir</literal> which is GNU info's default
> +      root node. Note that <literal>texinfoInteractive</literal> is added to the
> +      environment to give the <literal>install-info</literal> command.

`to give` is unspecific language.
