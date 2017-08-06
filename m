From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Sun, 06 Aug 2017 07:46:05 +0000
Message-ID: <27923.c320491535@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-320491535
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm yes I'm pretty sure I meant to leave that. Unfortunately I can't submit
PRs for the next couple days.
On Sun, Aug 6, 2017 at 3:37 AM Vladimír Čunát <notifications@github.com>
wrote:

> *@vcunat* commented on this pull request.
> ------------------------------
>
> In pkgs/top-level/release.nix
> <https://github.com/NixOS/nixpkgs/pull/27923#discussion_r131536231>:
>
> > @@ -54,43 +57,36 @@ let
>                jobs.manual
>                jobs.lib-tests
>                jobs.stdenv.x86_64-linux
> -              jobs.stdenv.i686-linux
>
> I know I'm late, but I'd personally keep stdenv in there, as we still want
> to support *some* packages built by it (e.g. wine).
>
> —
> You are receiving this because you authored the thread.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/27923#pullrequestreview-54529193>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAErrK5bV9e7VD06A1hu-O9fmYAzJC9aks5sVW02gaJpZM4OtNvm>
> .
>
