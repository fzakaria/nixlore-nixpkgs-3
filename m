From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable tests for zope.configuration on Python3.6
Date: Thu, 19 Jan 2017 12:32:23 +0000
Message-ID: <21672.c273765280@nixpkgs.nixlore.dev>
In-Reply-To: <21672@nixpkgs.nixlore.dev>
References: <21672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21672#issuecomment-273765280
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a regression in setuptools :/

https://github.com/pypa/setuptools/issues/912

Sent from mobile. Please excuse my brevity.

On 19 Jan 2017 12:02 p.m., "Robin Gloster" <notifications@github.com> wrote:

> Fails on 3.5, too.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21672#issuecomment-273759274>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAt8w7Wi0cBsLG2dlMr6UShG-56ajbcsks5rT1C3gaJpZM4Lbf42>
> .
>
