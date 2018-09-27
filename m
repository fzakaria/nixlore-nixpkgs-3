From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq module: Update documentation
Date: Thu, 27 Sep 2018 09:49:26 +0000
Message-ID: <47346.rc220860770@nixpkgs.nixlore.dev>
In-Reply-To: <47346.patch.4aa30166d160@nixpkgs.nixlore.dev>
References: <47346@nixpkgs.nixlore.dev> <47346.patch.4aa30166d160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47346#discussion_r220860770
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
> @@ -87,20 +87,37 @@ in {
> [...]
>          description = ''
> -          Verbatim advanced configuration file contents.
> -          Prefered way is to use configItems.
> +          Verbatim advanced configuration file contents using the Erlang syntax.
> +          This is also known as the <literal>advanced.config</literal> file or the old config format.
> +
> +          Where possible, the use <literal>configItems</literal> is preferred. However, nested
> +          data structures can only be expressed properly using the <literal>configItems</literal> option.

I think you meant `config` instead of `configItems` here
