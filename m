From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: don't use jemalloc w/musl
Date: Mon, 10 Sep 2018 17:16:42 +0000
Message-ID: <46450.c419990621@nixpkgs.nixlore.dev>
In-Reply-To: <46450@nixpkgs.nixlore.dev>
References: <46450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46450#issuecomment-419990621
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it seems to exist in our glibc's include directory (in `glibc.dev`).
Dunno.

On Mon, Sep 10, 2018 at 9:46 AM Orivej Desh <notifications@github.com>
wrote:

> I had used musl with jemalloc 3.6.0.
>
> sys/sysctl.h seems to be a BSD header, it does not exist on Linux even
> with Glibc.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/46450#issuecomment-419939723>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAx4sqE52ry6B7K7XFAPvgM4g8GmIsMWks5uZntZgaJpZM4Wgfnf>
> .
>
