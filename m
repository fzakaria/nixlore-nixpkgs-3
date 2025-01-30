From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Thu, 30 Jan 2025 23:23:04 +0000
Message-ID: <378092.c2625904290@nixpkgs.nixlore.dev>
In-Reply-To: <378092@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#issuecomment-2625904290
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250130232304.e5oNmAxlScUxPiRj6nipuVbtQZiRjUfqcEJVPQvlVeM@z>

> At snarkos they have an update subcommand :
>
> ```shell
> snarkos update --help
> Update snarkOS
> 
> Usage: snarkos update [OPTIONS]
> 
> Options:
>   -l, --list               Lists all available versions of snarkOS
>   -q, --quiet              Suppress outputs to terminal
>   -v, --version <VERSION>  Update to specified version
>   -h, --help               Print help
> ```
>
> This I assume should not be used when running on nix, how should I handle it?

I think you should not try to patch it, I would keep it like this.
