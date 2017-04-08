From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it still worth splitting up gcc/gfortran/etc. into completely separate derivations?
Date: Sat, 08 Apr 2017 12:18:02 +0000
Message-ID: <24708.c292714434@nixpkgs.nixlore.dev>
In-Reply-To: <24708@nixpkgs.nixlore.dev>
References: <24708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292714434
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a question since I don't know much about the highly complex gcc
expression beyond what I said: that I occasionally need to make changes to
it and building several highly correlated derivations that all take several
hours to build, to make sure my change works, is unpleasant.

@butterflya If you have an issue, can you be more specific about who should
do what differently?
On Sat, Apr 8, 2017 at 08:13 butterflya <notifications@github.com> wrote:

> I have a meta comment, which is that I'd like to see a higher standard for
> proposals.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/24708#issuecomment-292714219>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKPxoD8koQ7dbGeoOsimt4FpFThhOuks5rt3ntgaJpZM4M236D>
> .
>
