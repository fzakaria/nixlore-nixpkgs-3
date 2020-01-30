From: "simson" <simson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3ipc: 1.6.0 -> 2.1.1
Date: Thu, 30 Jan 2020 09:26:57 +0000
Message-ID: <78783.c580162724@nixpkgs.nixlore.dev>
In-Reply-To: <78783@nixpkgs.nixlore.dev>
References: <78783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78783#issuecomment-580162724
X-GitHub-Login: simson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. The package is not ready as it can't pass tests yet. I
should have wait till everything was ok.

Sorry for the inconvenience.

I'll be back when ready

Le jeu. 30 janv. 2020 à 02:11, Jon <notifications@github.com> a écrit :

> *@jonringer* commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/i3ipc/default.nix
> <https://github.com/NixOS/nixpkgs/pull/78783#discussion_r372715523>:
>
> >
>
>    src = fetchFromGitHub {
>
>      owner  = "acrisci";
>
>      repo   = "i3ipc-python";
>
>      rev    = "v${version}";
>
> -    sha256 = "0sb525wvwcnikjaqzha94xr97r1gjys30csmaj17swlxgyczxvq5";
>
> +    sha256 = "0vnvi8wqm3mzcmc49mzb4327sv8kw33gdykrsdkpj5bj24xdk432";
>
>
> ⬇️ Suggested change
>
> -    sha256 = "0vnvi8wqm3mzcmc49mzb4327sv8kw33gdykrsdkpj5bj24xdk432";
>
> +    sha256 = "10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk";
>
>
> hash mismatch in fixed-output derivation '/nix/store/dj2kvaib8d0zk3yc9k11gjiwlxwqksy6-source':
>
>   wanted: sha256:0vnvi8wqm3mzcmc49mzb4327sv8kw33gdykrsdkpj5bj24xdk432
>
>   got:    sha256:10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk
>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/78783?email_source=notifications&email_token=AAER3ODLARVQV2OBBDONEM3RAISLPA5CNFSM4KNLSBM2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCTSKT2I#pullrequestreview-350530025>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAER3OBGZB4E3KPNMEKPGWLRAISLPANCNFSM4KNLSBMQ>
> .
>
