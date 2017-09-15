From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq_server: 3.6.6 -> 3.6.10
Date: Fri, 15 Sep 2017 14:03:56 +0000
Message-ID: <29350.rc139157207@nixpkgs.nixlore.dev>
In-Reply-To: <29350.rc139113429@nixpkgs.nixlore.dev>
References: <29350@nixpkgs.nixlore.dev> <29350.rc139113429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29350#discussion_r139157207
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
> @@ -7,11 +7,11 @@
>  stdenv.mkDerivation rec {
>    name = "rabbitmq-server-${version}";
>  
> -  version = "3.6.6";
> +  version = "3.6.10";
>  
>    src = fetchurl {
> -    url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/rabbitmq_v3_6_6/rabbitmq-server-3.6.6.tar.xz";

mainly for convenience: the github url has 2 places for the version, one of which is not easy to interpolate
