From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Fri, 26 Jan 2018 04:01:49 +0000
Message-ID: <34265.rc164030688@nixpkgs.nixlore.dev>
In-Reply-To: <34265.patch.b85f343e2c8d@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev> <34265.patch.b85f343e2c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#discussion_r164030688
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
> @@ -1,21 +1,21 @@
> -{ stdenv, fetchurl, erlang, python, libxml2, libxslt, xmlto
> -, docbook_xml_dtd_45, docbook_xsl, zip, unzip, rsync
> +{ stdenv, fetchurl, erlang, elixir_1_5, python, libxml2, libxslt, xmlto

I would rather use the name `elixir` here and explicitly pass the correct `elixir` version from `all-packages.nix`.
