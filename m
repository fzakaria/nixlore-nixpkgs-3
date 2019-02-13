From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandas failure on nixos-unstable: bump package ?
Date: Wed, 13 Feb 2019 08:16:27 +0000
Message-ID: <55684.c463101661@nixpkgs.nixlore.dev>
In-Reply-To: <55684@nixpkgs.nixlore.dev>
References: <55684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55684#issuecomment-463101661
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like tests need "hypothesis". I disabled the checks (as a quickfix)
and I can build pandas 0.24.1 for python3.

Le mer. 13 févr. 2019 à 16:52, Michael Raskin <notifications@github.com> a
écrit :

> Python2 version builds.
>
> I am not against a bump, but maybe @FRidh <https://github.com/FRidh>
> already knows that it should be done together with some other bumps.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/55684#issuecomment-463095255>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOu6EBYR_TmGC-Dv48dGE2rcL4bDOks5vM8RIgaJpZM4a4r_W>
> .
>
