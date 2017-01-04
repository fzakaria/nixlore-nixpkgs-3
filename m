From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv chroot, openjdk, statically-linked libraries in .so's, clang, and the procedure linkage table
Date: Wed, 04 Jan 2017 11:03:51 +0000
Message-ID: <21606.c270346658@nixpkgs.nixlore.dev>
In-Reply-To: <21606@nixpkgs.nixlore.dev>
References: <21606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270346658
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. Try `make BasicDreams`

On Wed, 4 Jan 2017 at 20:54 Nikolay Amiantov <notifications@github.com>
wrote:

> Can this be reproduced without building all the AOSP? I've successfully
> built and ran unit tests for Conscrypt (standalone) in a chrootenv. I don't
> remember anything specific which we do that can cause this (in my knowledge
> symbols can't be overridden with anything short of LD_PRELOAD -- and I
> haven't even imagined that *statically linked* PIC code can be affected
> with this!).
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270345029>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AB2crBJEcLTURk-CZKyaZABheMzto9b8ks5rO3pdgaJpZM4LZcj3>
> .
>
