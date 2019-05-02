From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.8.0 -> 0.8.3
Date: Thu, 02 May 2019 07:30:24 +0000
Message-ID: <59456.c488576845@nixpkgs.nixlore.dev>
In-Reply-To: <59456@nixpkgs.nixlore.dev>
References: <59456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59456#issuecomment-488576845
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't exactly this PR but some other buildRustPackage related thing. See
https://github.com/NixOS/nixpkgs/issues/60668.

It looks like the cargo-vendor update is to blame - at least partially.

On Thu, 2 May 2019, 09:23 Jörg Thalheim, <notifications@github.com> wrote:

> No this actually broke the vendor checksum for me.
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/59456#issuecomment-488575447>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAE365HDEXPQYMG75MXYPGLPTKJI3ANCNFSM4HF2EN2A>
> .
>
