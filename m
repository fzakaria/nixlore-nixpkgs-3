From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: build embedded, uwsgi: enable php plugin
Date: Sat, 22 Oct 2016 06:44:37 +0000
Message-ID: <19139.rc84571555@nixpkgs.nixlore.dev>
In-Reply-To: <19139.patch.0c4628dc30c8@nixpkgs.nixlore.dev>
References: <19139@nixpkgs.nixlore.dev> <19139.patch.0c4628dc30c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19139#discussion_r84571555
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
> @@ -4,7 +4,8 @@
>  , pam, withPAM ? false
>  , systemd, withSystemd ? false
>  , python2, python3, ncurses
> -, ruby
> +, ruby, php-embed
> +, openldap

openldap is not used.
