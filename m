From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] uhd: 3.14.0.0 -> 3.15.0.0
Date: Fri, 03 Apr 2020 13:45:33 +0000
Message-ID: <84183.c608442071@nixpkgs.nixlore.dev>
In-Reply-To: <84183@nixpkgs.nixlore.dev>
References: <84183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84183#issuecomment-608442071
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the options make the ensuing binary much smaller. Like removing
some of the X300 images. This can matter when trying to deploy to small
distributed systems.

On Fri, Apr 3, 2020 at 8:27 AM Bjørn Forsman <notifications@github.com>
wrote:

> *@bjornfor* approved this pull request.
>
> Nit: I don't see why we need uhd to be so configurable (i.e. all the
> device flags), but it's not important.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/84183#pullrequestreview-387209177>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABLSDF3H7X5WUYJV7ZFMLTRKXI4BANCNFSM4L34UFRQ>
> .
>
