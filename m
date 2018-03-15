From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Thu, 15 Mar 2018 09:14:00 +0000
Message-ID: <35557.rc174716582@nixpkgs.nixlore.dev>
In-Reply-To: <35557.patch.7c680e1f3940@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev> <35557.patch.7c680e1f3940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#discussion_r174716582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,80 +1,72 @@
> [...]
> +  meta = with lib; {
> +    homepage    = https://flexget.com/;
>      description = "Multipurpose automation tool for content like torrents";
> -    license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ domenkozar tari ];
> -    broken = true; # as of 2018-02-09
> +    license     = licenses.mit;
> +    maintainers = with maintainers; [ ];

@domenkozar @tari  are you ok with this? I tried to align the maintainers field with reality.
