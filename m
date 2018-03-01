From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Thu, 01 Mar 2018 00:06:24 +0000
Message-ID: <35557.rc171427380@nixpkgs.nixlore.dev>
In-Reply-To: <35557.rc171425999@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev> <35557.rc171425999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#discussion_r171427380
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,80 +1,48 @@
> [...]
> +  meta = with stdenv.lib; {
> +    homepage    = https://flexget.com/;
>      description = "Multipurpose automation tool for content like torrents";
> -    license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ domenkozar tari ];
> -    broken = true; # as of 2018-02-09
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ domenkozar tari ];

No, never in fact. I have been trying to fix packages reported in https://github.com/NixOS/nixpkgs/issues/34775
