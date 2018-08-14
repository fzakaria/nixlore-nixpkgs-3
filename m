From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Tue, 14 Aug 2018 21:59:58 +0000
Message-ID: <45013.c413030132@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413030132
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a package called blas that I used that works. It's segfaulting on
a test, and according to my debugger it's happening in a call to an
openblas method. Will post more details soon.

On Tue, Aug 14, 2018, 5:17 PM Timo Kaufmann <notifications@github.com>
wrote:

> I don't think there is such a thing as regular blas (might be wrong). blas
> just defines an interface and openblas and atlas are the two main
> implementations. It should stay with openblas if possible. openblas seems
> generally preferred, has more features and is better supported on nix (more
> optimizations).
>
> What error are you getting?
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413019204>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AFCgl8JhstGH4P13vKO7ivyC1p1nc1cyks5uQz5qgaJpZM4V71hc>
> .
>
