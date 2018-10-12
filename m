From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Fri, 12 Oct 2018 06:14:40 +0000
Message-ID: <48228.rc224679765@nixpkgs.nixlore.dev>
In-Reply-To: <48228.rc224612009@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev> <48228.rc224612009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#discussion_r224679765
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -227,31 +230,15 @@ in {
> [...]
> -    else
> -      {
> -        version = "7.2.10";
> -        sha256 = "17fsvdi6ihjghjsz9kk2li2rwrknm2ccb6ys0xmn789116d15dh1";
> -      }
> -  );
> +  php72 = generic {
> +    version = "7.2.8";

Yeah, that's kinda why I went to bed I think :smile: 

I will pick this up again tonight (about 10-11 hours from now).
