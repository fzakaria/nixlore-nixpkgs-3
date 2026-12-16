From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.glocaltokens: 0.7.3 -> 2.0.0
Date: Wed, 16 Dec 2026 16:53:00 +0000
Message-ID: <594930.rc4949737929@nixpkgs.nixlore.dev>
In-Reply-To: <594930.rc4746491585@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev> <594930.rc4746491585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930#discussion_r4949737929
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216165300.kzThV6vGrHXIH0e7CaOJ8tbTnilGtcJgGMQreUcXzLk@z>

> diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
> @@ -8,62 +8,65 @@
> [...]
>      "glocaltokens.scanner"
>    ];
>  
>    meta = {
>      description = "Library to extract google home devices local authentication tokens from google servers";
>      homepage = "https://github.com/leikoilja/glocaltokens";
> -    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${src.tag}";
> +    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/v${finalAttrs.version}";

No need to create a separate PR. A separate commit would be just fine, as I said earlier.
