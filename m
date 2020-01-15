From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace short URL from #63103 with full URL.
Date: Wed, 15 Jan 2020 14:07:10 +0000
Message-ID: <77768.rc366892859@nixpkgs.nixlore.dev>
In-Reply-To: <77768.rc366891810@nixpkgs.nixlore.dev>
References: <77768@nixpkgs.nixlore.dev> <77768.rc366891810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77768#discussion_r366892859
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -406,7 +406,7 @@ rec {
>                  In file ${def.file}
>                  a list is being assigned to the option config.${option}.
>                  This will soon be an error as type loaOf is deprecated.
> -                See https://git.io/fj2zm for more information.
> +                See https://github.com/NixOS/nixpkgs/pull/63103 for more information.

I thought about it, but decided instead to go with the idea that the original author intended there to be one full sentence per line. (The templated bits in the displayed message often greatly exceed the line length of the line I added.)
