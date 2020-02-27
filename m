From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rakudo: 2020.01.1 -> 2020.02
Date: Thu, 27 Feb 2020 01:50:19 +0000
Message-ID: <81146.rc384871482@nixpkgs.nixlore.dev>
In-Reply-To: <81146.patch.ffb6daf5d14e@nixpkgs.nixlore.dev>
References: <81146@nixpkgs.nixlore.dev> <81146.patch.ffb6daf5d14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81146#discussion_r384871482
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/rakudo/moarvm.nix b/pkgs/development/interpreters/rakudo/moarvm.nix
> @@ -3,12 +3,12 @@
> [...]
> -  version = "2020.01.1";
> +  version = "2020.02";
>  
>    src = fetchurl {
> -    url    = "https://github.com/MoarVM/MoarVM/releases/download/${version}/MoarVM-${version}.tar.gz";
> -    sha256 = "11rmlps6r3nqa9m2yyv9i2imahirsqmxbfay71f3gs4ql121xdnw";
> -  };
> +    url = "https://www.moarvm.org/releases/MoarVM-2020.02.tar.gz";

Shouldn't the `${version}` be embedded here? was this a copy/paste accident?
