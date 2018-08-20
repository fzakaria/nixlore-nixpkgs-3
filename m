From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help w/ `pijul: 0.8.0 -> 0.10.0`: error: the lock file needs to be updated but --frozen was passed to prevent this
Date: Mon, 20 Aug 2018 19:37:56 +0000
Message-ID: <45367.c414437324@nixpkgs.nixlore.dev>
In-Reply-To: <45367@nixpkgs.nixlore.dev>
References: <45367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45367#issuecomment-414437324
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should've commented, sorry. I had figured that out last night and fell
asleep before finishing it up (needs libsodium now too). I'll get to it
tonight or tomorrow. Thanks.

On Mon, Aug 20, 2018, 3:36 PM symphorien <notifications@github.com> wrote:

> It is probably that the cargo.lock is not in sync with the cargo.toml.
> you need to patch one to match the other, for example with the newly
> merged #44981 <https://github.com/NixOS/nixpkgs/pull/44981> cargoPatches
> attribute.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/45367#issuecomment-414436970>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAT9dOClSqqX133Kz5nA7eKY7zpLRDR0ks5uSw_SgaJpZM4WDYno>
> .
>
