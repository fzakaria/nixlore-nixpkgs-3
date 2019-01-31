From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-logstash: init at 0.4.6
Date: Thu, 31 Jan 2019 04:11:29 +0000
Message-ID: <54975.rc252529595@nixpkgs.nixlore.dev>
In-Reply-To: <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
References: <54975@nixpkgs.nixlore.dev> <54975.patch.fedc7d09cd77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54975#discussion_r252529595
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-logstash/default.nix b/pkgs/development/python-modules/python-logstash/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    inherit pname version;
> +    sha256 = "13763yx0k655y0c8gxv7jj6cqp45zypx2fmnc56jnn9zz1fkx50h";
> +  };
> +
> +  nativeBuildInputs = [ pika ];
> +
> +  meta = with lib; {
> +    description = "Python logging handler for Logstash. http://logstash.net/";

Putting links is the description isn't helpful.
That would be better to have in `homepage`.

Also having `maintainers` set is good thing to have too.
