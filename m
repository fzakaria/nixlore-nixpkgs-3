From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Thu, 20 Feb 2020 13:42:26 +0000
Message-ID: <80379.c589028557@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-589028557
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those google packages are needed by apache-airflow too.

Perhaps there is enough of us to get at least one version in good shape for
this release?

On Thu, 20 Feb 2020 at 8:22 AM Konrad Borowski <notifications@github.com>
wrote:

> In fact, I looked at aiohttp, one of packages that depends on
> pytest-timeout. Turns out this requirement was deleted: aio-libs/aiohttp@
> 00f5c40
> <https://github.com/aio-libs/aiohttp/commit/00f5c40533b3095c31c6502bdea0e0d46a08fec7>
>
> —
> You are receiving this because you are on a team that was mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/80379?email_source=notifications&email_token=AAANNV6SQ6WRAG2WHBQHTETRDZ7YVA5CNFSM4KWZNMRKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEMN3VRY#issuecomment-589019847>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAANNV5EGRQKTIIOFJ7BN63RDZ7YVANCNFSM4KWZNMRA>
> .
>
