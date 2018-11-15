From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] nss, libpng updates
Date: Thu, 15 Nov 2018 11:24:34 +0000
Message-ID: <50374.c439008085@nixpkgs.nixlore.dev>
In-Reply-To: <50374@nixpkgs.nixlore.dev>
References: <50374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-439008085
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they will all be required. There might be more but those seem like the
"impactful" (massrebuild) ones.

I would even try to package the beta versions to make sure it
compiles/works fine.

On Thu, 15 Nov 2018, 11:33 Vladimír Čunát, <notifications@github.com> wrote:

> These two (and sqlite) will be all needed for FF 64 in about four weeks
> from now? If so, I expect we can delay cherry-picking them to 18.09 by a
> couple weeks (to get even more confidence).
>
> Encrypted SNI support 🎉 we might actually get reasonable DNS/hostname
> privacy in practice.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438994359>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dHd7qDeNjVsmbjvAa_oo6zP-huP2ks5uvUMFgaJpZM4YezU7>
> .
>
