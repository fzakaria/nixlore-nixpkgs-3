From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 16:45:08 +0000
Message-ID: <65017.c512896254@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512896254
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not. I've confirmed myself and it's clear from reading the meson.build
that it's not.

On Thu, Jul 18, 2019, 17:44 Matthew Bauer <notifications@github.com> wrote:

> *@matthewbauer* commented on this pull request.
> ------------------------------
>
> In pkgs/development/libraries/mesa/default.nix
> <https://github.com/NixOS/nixpkgs/pull/65017#discussion_r304989190>:
>
> > @@ -5,7 +5,7 @@
>  , libelf, libvdpau, python3Packages
>  , libglvnd
>  , enableRadv ? true
> -, galliumDrivers ? ["auto"]
> +, galliumDrivers ? ["auto" "iris" ]
>
> "iris" should just be built on linux
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/65017?email_source=notifications&email_token=AACP25BLCYVO74D25RHRBJTQACFW7A5CNFSM4IEYG2E2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOB64HM5I#pullrequestreview-263747189>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AACP25BR6UBPP4YCXENXWELQACFW7ANCNFSM4IEYG2EQ>
> .
>
