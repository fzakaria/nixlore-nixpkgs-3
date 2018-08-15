From: "bsima" <bsima@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.4.5 -> 0.6.0
Date: Wed, 15 Aug 2018 13:45:44 +0000
Message-ID: <45041.c413202047@nixpkgs.nixlore.dev>
In-Reply-To: <45041@nixpkgs.nixlore.dev>
References: <45041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45041#issuecomment-413202047
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for letting me know, and thanks for merging this!

I did try to rebase onto master but there were a ton of conflicts to resolve and I wasn’t sure what to do. Rebasing to release-18.03 worked without a conflict.

Sorry I should have explained, but honestly I didn’t expect this to be merged so quickly :)

> On Aug 15, 2018, at 04:42, Timo Kaufmann <notifications@github.com> wrote:
>
> I just noticed that this PR was based on release-18.03. It should have been based on master.
>
> release-18.03 is a release support branch. Only minor package updates and bugfixes should be pushed there. master is the "rolling release" branch from which the next release will be cut.
>
> I'll fix this for you, no big deal. I should have paid more attention before merging. Just remember it next time :)
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
