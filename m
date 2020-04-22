From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pylatexenc: 2.1 -> 2.2
Date: Wed, 22 Apr 2020 01:02:58 +0000
Message-ID: <85676.c617487168@nixpkgs.nixlore.dev>
In-Reply-To: <85676@nixpkgs.nixlore.dev>
References: <85676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85676#issuecomment-617487168
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe if I rebase it onto master, the build would go easier? Scipy
shouldn't have to rebuild based on this, it does need to rebuild after the
Blas merge referenced above.

On Tue, Apr 21, 2020, 7:24 PM Jon <notifications@github.com> wrote:

> unfortunately, this causes rebuilds of scipy and a few other heavy weight
> packages. But I am building it. Also, I should have my 3990X server up
> soon, which should be able to to build these very quickly.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/85676#issuecomment-617462563>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYI2W2ZCDQQUIIUWJH6TRNYTLRANCNFSM4MNIZGVA>
> .
>
