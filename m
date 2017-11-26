From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-config-printer: fix python path
Date: Sun, 26 Nov 2017 10:16:15 +0000
Message-ID: <32024.c346997487@nixpkgs.nixlore.dev>
In-Reply-To: <32024@nixpkgs.nixlore.dev>
References: <32024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32024#issuecomment-346997487
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, since master already received a fix. On stable I accidentally
introduced `pysmb` while porting the patch. The stable patch minus pysmb is
correct.

On Nov 26, 2017 11:14 AM, "Bjørn Forsman" <notifications@github.com> wrote:

> Now I'm confused. The patch is reverted on master and not on
> release-17.09. Is that how it's supposed to be?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/32024#issuecomment-346997370>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dFhw3FWflstejDB3P6iLELk-fFatks5s6Tn9gaJpZM4QqZi->
> .
>
