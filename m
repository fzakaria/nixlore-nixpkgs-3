From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: v0.0.1 -> v0.0.3
Date: Wed, 11 Mar 2020 19:53:23 +0000
Message-ID: <82285.c597835648@nixpkgs.nixlore.dev>
In-Reply-To: <82285@nixpkgs.nixlore.dev>
References: <82285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82285#issuecomment-597835648
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is expected.

On Wed, Mar 11, 2020, 12:47 Jon <notifications@github.com> wrote:

> *@jonringer* commented on this pull request.
>
> I get this error:
>
> [nix-shell:/home/jon/.cache/nixpkgs-review/pr-82285-1]$ ./results/cfdyndns/bin/cfdyndns --help
> thread 'main' panicked at 'Environment Variable 'CLOUDFLARE_RECORDS' must be set!', src/libcore/option.rs:1188:5
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.
>
> if this is intended behavior, I guess that's fine
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/82285#pullrequestreview-373072347>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACP25ESYKU6SGQGD2TZBY3RG7TEDANCNFSM4LFJALPA>
> .
>
