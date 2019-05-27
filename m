From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kitty` complains about missing EGL under Wayland
Date: Mon, 27 May 2019 06:18:19 +0000
Message-ID: <61470.c496092008@nixpkgs.nixlore.dev>
In-Reply-To: <61470@nixpkgs.nixlore.dev>
References: <61470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61470#issuecomment-496092008
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but I specifically am running Wayland and expect it to work in
Wayland.

On Sun, May 26, 2019, 11:08 PM Daniël de Kok <notifications@github.com>
wrote:

> I've found the problem: Kitty 0.14.0 has switched to the Wayland backend
> by default on Wayland. Setting
>
> export KITTY_DISABLE_WAYLAND=1
>
> makes Kitty work again.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/61470?email_source=notifications&email_token=AACP25D77RVO7SKZQJ256SDPXN3FXA5CNFSM4HMTM5C2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODWI3WLA#issuecomment-496089900>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AACP25FB6U4WYCB6SSK33ATPXN3FXANCNFSM4HMTM5CQ>
> .
>
