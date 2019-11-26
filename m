From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: https://cache.nixos.org/ -> https://cache.nixos.org
Date: Tue, 26 Nov 2019 16:05:33 +0000
Message-ID: <74271.c558698863@nixpkgs.nixlore.dev>
In-Reply-To: <74271@nixpkgs.nixlore.dev>
References: <74271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74271#issuecomment-558698863
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup.

On Tue, Nov 26, 2019 at 5:04 PM Yegor Timoshenko <notifications@github.com>
wrote:

> *@yegortimoshenko* commented on this pull request.
> ------------------------------
>
> In nixos/modules/services/misc/nix-daemon.nix
> <https://github.com/NixOS/nixpkgs/pull/74271#discussion_r350834397>:
>
> > @@ -380,7 +380,7 @@ in
>    config = {
>
>      nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
> -    nix.binaryCaches = [ "https://cache.nixos.org/" ];
>
> By relying, are you referring to
> https://github.com/cachix/cachix/blob/275f732676c06aa23ae6c93049c5e54cb12ce30c/cachix/src/Cachix/Client/InstallationMode.hs#L158,
> i.e. there will be two copies of the same binary cache listed in
> /etc/nix/nix.conf?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/74271?email_source=notifications&email_token=AAA63AYITDVP52CUBWQES5TQVVCKHA5CNFSM4JRZYKR2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCNBBSSA#discussion_r350834397>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA63A27RJHMBF3XM6UO2ELQVVCKHANCNFSM4JRZYKRQ>
> .
>
