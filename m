From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Mon, 17 Jun 2019 09:05:36 +0000
Message-ID: <63201.c502599032@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201#issuecomment-502599032
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `mkAfter [...] `?

On Mon, 17 Jun 2019, 11:03 Jan Tojnar, <notifications@github.com> wrote:

> Do not we have some functor that would modify list merge rule?
>
> E.g. option = mergeList [ foo ]; vs. option = mkForce xxx [ foo ]
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/63201?email_source=notifications&email_token=AAE365BLYC74HLVBP6P5OLDP25HN5A5CNFSM4HYQ6BWKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODX2QU2I#issuecomment-502598249>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAE365FSHGOYMPNHUDAY32TP25HN5ANCNFSM4HYQ6BWA>
> .
>
