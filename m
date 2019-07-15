From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.8.0 -> 0.9.0
Date: Mon, 15 Jul 2019 07:01:41 +0000
Message-ID: <64773.rc303304613@nixpkgs.nixlore.dev>
In-Reply-To: <64773.rc303301950@nixpkgs.nixlore.dev>
References: <64773@nixpkgs.nixlore.dev> <64773.rc303301950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64773#discussion_r303304613
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
> @@ -52,6 +52,6 @@ buildRustPackage rec {
>      '';
>      homepage = https://the.exa.website;
>      license = licenses.mit;
> -    maintainers = [ maintainers.ehegnes ];
> +    maintainers = [ maintainers.ehegnes maintainers.lilyball ];

I think at work, it's because no one wants to use git on the command line, but also not have a bunch of micro-commits. So like all good compromises, we selected something that kinda crap :)
