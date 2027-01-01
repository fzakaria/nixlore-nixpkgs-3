From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 14:54:40 +0000
Message-ID: <553364.rc5117162824@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585160569@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585160569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5117162824
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101145440.0EPN7IQ_HI4dCcStLdO59orCxf_iCGZmB1WnwXSA07Q@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +
> +    # Inputs
>  
> -        subOptions =
> +    `mode` (optional, default `"input"`)
> +
> +    : When `"input"`, only options without defaults are marked in `required`.
> +      When `"output"`, all evaluated options are marked in `required`.

thanks for documenting it.
it might be worth a mention in the PR as a limitation as well, but either way, let's mark this thread resolved then.
