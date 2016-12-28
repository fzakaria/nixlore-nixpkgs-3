From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: Create ABI-version'd libtinfo
Date: Wed, 28 Dec 2016 08:14:05 +0000
Message-ID: <21368.c269442312@nixpkgs.nixlore.dev>
In-Reply-To: <21368@nixpkgs.nixlore.dev>
References: <21368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21368#issuecomment-269442312
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the ln call needs to be moved out of the libs loop. Weird it worked
for me. Maybe it was just dumb luck that autoconf resolved it correctly
when I needed it. I'll fix it up tonight.

On Wed, 28 Dec 2016, 18:07 Vladimír Čunát, <notifications@github.com> wrote:

> The symlink points to bad target, I believe. It's libpanelw.so ATM. I
> fail to understand the intention of c826ec6
> <https://github.com/NixOS/nixpkgs/commit/c826ec60909a00b6093b708aa907f7f1dd018558>
> .
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21368#issuecomment-269441655>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AB2crIJHbe-4EuiX4rYGAQrFtnorE1Ymks5rMhjBgaJpZM4LUfsB>
> .
>
