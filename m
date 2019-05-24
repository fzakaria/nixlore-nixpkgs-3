From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avahi: set service directory and refactor module
Date: Fri, 24 May 2019 13:07:08 +0000
Message-ID: <61945.rc287350761@nixpkgs.nixlore.dev>
In-Reply-To: <61945.patch.18086581c2d9@nixpkgs.nixlore.dev>
References: <61945@nixpkgs.nixlore.dev> <61945.patch.18086581c2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61945#discussion_r287350761
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,241 @@ let
> [...]
> +              </service>
> +            </service-group>
> +          ''';
> +        }
> +      '';
> +      description = ''
> +        Specify custom service definitions which are placed in the avahi service directory.
> +        See the avahi.service(5) manpage for detailed information.

Can also use `<citerefentry><refentrytitle>avahi.service</refentrytitle><manvolnum>5</manvolnum></citerefentry>` here
