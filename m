From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq module: Update documentation
Date: Sun, 21 Oct 2018 09:11:10 +0000
Message-ID: <47346.rc226854509@nixpkgs.nixlore.dev>
In-Reply-To: <47346.patch.4aa30166d160@nixpkgs.nixlore.dev>
References: <47346@nixpkgs.nixlore.dev> <47346.patch.4aa30166d160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47346#discussion_r226854509
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/amqp/rabbitmq.nix b/nixos/modules/services/amqp/rabbitmq.nix
> @@ -87,20 +87,37 @@ in {
> [...]
> +          which is a simple key-value format that can not express nested
> +          data structures. This is known as the <literal>rabbitmq.conf</literal> file,
> +          although outside NixOS that filename may have Erlang syntax, particularly
> +          prior to RabbitMQ 3.7.0.
> +
> +          If you do need to express nested data structures, you can use
> +          <literal>config</literal> option. Configuration from <literal>config</literal>
> +          will be merged into the these options by RabbitMQ at runtime to

Problem with `the these`
