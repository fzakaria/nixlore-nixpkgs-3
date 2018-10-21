From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq module: Update documentation
Date: Sun, 21 Oct 2018 09:15:20 +0000
Message-ID: <47346.rc226854634@nixpkgs.nixlore.dev>
In-Reply-To: <47346.patch.4aa30166d160@nixpkgs.nixlore.dev>
References: <47346@nixpkgs.nixlore.dev> <47346.patch.4aa30166d160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47346#discussion_r226854634
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
> @@ -87,20 +87,37 @@ in {
> [...]
>          type = types.str;
>          description = ''
> -          Verbatim advanced configuration file contents.
> -          Prefered way is to use configItems.
> +          Verbatim advanced configuration file contents using the Erlang syntax.
> +          This is also known as the <literal>advanced.config</literal> file or the old config format.
> +
> +          Where possible, the use <literal>configItems</literal> is preferred. However, nested

"the use **of** configItems"  _or_  "using configItems"  _or just_ "configItems is preferred whenever possible"
