From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Thu, 25 Oct 2018 22:19:24 +0000
Message-ID: <46534.c433224834@nixpkgs.nixlore.dev>
In-Reply-To: <46534@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-433224834
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, 25 Oct 2018 12:32:24 -0700, John Ericson <notifications@github.com> wrote:
> Yeah that's a glibc faillure. Try a `crossSystem` of `{ config = "x86_64-unknown-linux-musl"; }`.
>

:grin: I love just seeing that mentioned, it's so cool it's even a
little bit possible to so easily express that.

Less awesome is this: unfortunately I haven't yet added support for
building openjdk w/musl, so presently attempting to build it will
assert or throw an error :(.

There's no reason it would be overly difficult,
and I'd be happy to provide guidance if anyone wanted to tackle it.

> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-433177246Non-text part: text/html
