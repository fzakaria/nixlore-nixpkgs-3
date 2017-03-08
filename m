From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build nodejs sqlite package
Date: Wed, 08 Mar 2017 08:59:58 +0000
Message-ID: <4842.c284985040@nixpkgs.nixlore.dev>
In-Reply-To: <4842@nixpkgs.nixlore.dev>
References: <4842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4842#issuecomment-284985040
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see. In any case, OP wants to install `nodePackages.ghost` which has a
dependency on `sqlite3`, which refuses to build in our environment it seems.

The error is very odd, surely `/usr/bin/env` exists?

On Wed, Mar 8, 2017 at 9:56 AM Linus Heckemann <notifications@github.com>
wrote:

> I mean in nixpkgs. nodePackages does not contain many packages at all,
> and sqlite3 is not among the few that it does.
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/4842#issuecomment-284984122>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlsBeYCzeVBDDPa7V9NHLd_sqUhROks5rjm0igaJpZM4C3MKk>
> .
>
