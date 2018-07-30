From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Mon, 30 Jul 2018 21:59:22 +0000
Message-ID: <44213.c409025540@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-409025540
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC upstream considers this a feature but we csn try anyway.

On Mon, 30 Jul 2018, 20:13 xeji, <notifications@github.com> wrote:

> Swapping the flag makes a lot of sense. But then I don't really like the
> idea of a nixpkgs-specific patch altering a crucial tool's behavior in a
> non-standard way. Any chance we can get upstream to fix this?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-408958996>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dMqjDf7MOvoEC4rh46AlDyP-4a0Wks5uL0y7gaJpZM4VllFT>
> .
>
