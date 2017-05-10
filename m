From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build more slow python packages in Hydra
Date: Wed, 10 May 2017 11:11:46 +0000
Message-ID: <25630.c300450612@nixpkgs.nixlore.dev>
In-Reply-To: <25630@nixpkgs.nixlore.dev>
References: <25630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25630#issuecomment-300450612
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its not just about detecting, but also about actually fixing. Even when we
were still building Python packages 100-200 were broken at any time.

On Wed, May 10, 2017 at 1:08 PM, Linus Heckemann <notifications@github.com>
wrote:

> IMHO building small packages too would be nice. Regressions like #25530
> <https://github.com/NixOS/nixpkgs/issues/25530> can go undetected because
> they're not built on hydra. Or is there some other mechanism in place that
> can detect them?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/25630#issuecomment-300449848>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACB87424YNnPv3rg1t9glSvhnRTac8xTks5r4ZqUgaJpZM4NUuOC>
> .
>
