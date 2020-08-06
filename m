From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: improve our downstream patch situation
Date: Thu, 06 Aug 2020 11:24:14 +0000
Message-ID: <80038.c669870094@nixpkgs.nixlore.dev>
In-Reply-To: <80038@nixpkgs.nixlore.dev>
References: <80038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-669870094
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arian: can you explain the downsides of your current version and why we
shouldn't just move to the much simpler expression? I guess generators etc.
are not working / aren't being discovered?

On Thu, Aug 6, 2020, 11:25 Arian van Putten <notifications@github.com>
wrote:

> FYI; I am currently running a systemd that only requires 1 patch in
> path-util.h:
>
>
> https://github.com/arianvp/server-optimised-nixos/blob/master/overlays/systemd.nix
>
> https://github.com/arianvp/server-optimised-nixos/blob/master/modules/stage-1.nix#L84-L114
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-669817951>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAE365CHAOGS2RTBZUF4Z5DR7JZJVANCNFSM4KUYCWEQ>
> .
>
