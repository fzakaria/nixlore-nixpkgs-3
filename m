From: "tviti" <tviti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: init at 6.1.0
Date: Mon, 24 Aug 2020 08:14:29 +0000
Message-ID: <88837.c678979496@nixpkgs.nixlore.dev>
In-Reply-To: <88837@nixpkgs.nixlore.dev>
References: <88837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88837#issuecomment-678979496
X-GitHub-Login: tviti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching those. Suppose I'm not 100% on when to use one vs the
other.

Is it always preferable to define the pname attr in a derivation, instead
of name?

On Sun, Aug 23, 2020, 10:00 PM Lassulus <notifications@github.com> wrote:

> whupps, missed some name/pname issues. fixed it on master in cedef0c
> <https://github.com/NixOS/nixpkgs/commit/cedef0c6c7604a387e2eae1e04dd89b7ff320ef1>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/88837#issuecomment-678972751>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AARFZCAD2DBNLVSN5CA6R3TSCIMY5ANCNFSM4NJDI24A>
> .
>
