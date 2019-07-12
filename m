From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.scipy: inherit the correct version
Date: Fri, 12 Jul 2019 20:36:24 +0000
Message-ID: <64678.c511025099@nixpkgs.nixlore.dev>
In-Reply-To: <64678@nixpkgs.nixlore.dev>
References: <64678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64678#issuecomment-511025099
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. I think we should actually get rid of this top-level version
attribute asap because it has caused this kind of trouble more often.

On Fri, Jul 12, 2019, 22:31 Timo Kaufmann <notifications@github.com> wrote:

> Merged #64678 <https://github.com/NixOS/nixpkgs/pull/64678> into master.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/64678?email_source=notifications&email_token=AAQHZ36R4EPBBJC6IZQM4ILP7DS2RA5CNFSM4ICQM73KYY3PNVWWK3TUL52HS4DFWZEXG43VMVCXMZLOORHG65DJMZUWGYLUNFXW5KTDN5WW2ZLOORPWSZGOSPJ22OI#event-2480123193>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAQHZ34BKAWFKLSPFT3SPZ3P7DS2RANCNFSM4ICQM73A>
> .
>
