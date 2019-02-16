From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Sat, 16 Feb 2019 03:10:42 +0000
Message-ID: <55848.c464278390@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464278390
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure if ld64 supports those linker scripts. That could be what’s causing the issue.

Sent from my iPhone

> On Feb 15, 2019, at 5:50 PM, Bas van Dijk <notifications@github.com> wrote:
>
> Of course we could also adapt GHC to support linker scripts as I mentioned in the GHC ticket...
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
