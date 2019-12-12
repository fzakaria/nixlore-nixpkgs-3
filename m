From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add GNU threading and Fortran libraries to MKL package
Date: Thu, 12 Dec 2019 07:01:44 +0000
Message-ID: <75526.c564878040@nixpkgs.nixlore.dev>
In-Reply-To: <75526@nixpkgs.nixlore.dev>
References: <75526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75526#issuecomment-564878040
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have an example on how to make a split-output derivation that I can
follow, I'd be happy to try, even in this PR.

On Thu, Dec 12, 2019, 05:28 Benjamin Hipple <notifications@github.com>
wrote:

> *@bhipple* approved this pull request.
>
> The mkl package is getting quite big at this point. It might make sense
> to consider making a split-output derivation with a dev package that has
> the static libs, headers, and pcfiles, but it looks like your PR only takes
> it from 1.4G to 1.6G, so I could see that being done in a follow-up.
>
> We install all the libraries on Darwin, so doing so on Linux as well seems
> like a good change to me.
>
> CC @markuskowa <https://github.com/markuskowa> if you have any opinions.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/75526?email_source=notifications&email_token=AA4JOEKGRBIDLBDHTJEHNATQYG4WJA5CNFSM4JZUJCCKYY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCO5HSRA#pullrequestreview-330987844>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AA4JOEOLRHTDOC47FWJL2QTQYG4WJANCNFSM4JZUJCCA>
> .
>
