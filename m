From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.65.3 -> 7.66.0
Date: Thu, 24 Oct 2019 17:25:16 +0000
Message-ID: <68743.c546019719@nixpkgs.nixlore.dev>
In-Reply-To: <68743@nixpkgs.nixlore.dev>
References: <68743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68743#issuecomment-546019719
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 21 Oct 2019 23:40:53 -0700, volth <notifications@github.com> wrote:
> This broke `perlPackages.WWWCurl` and then `nix1`

Oh no! Sorry about that.

Looking into it a bit, for perlPackages.WWWCurl looks some solid players
have solutions they're happy with:

https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=241280

(which mentions debian's solution, so hopefully between the two we're
good ;))

-----

I'd expect offhand for nix1 to dep on a perl curl package :),
so hopefully issues there can be fixed as well.
(but if there is a separate issue please let me know)

if someone has a fire under them and wants to take things from here
that'd be great (I can definitely help test/review, sorry) but otherwise
I'll try to get to this soon.

Sorry for the breakage, esp something like nix (even if 1).

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/68743#issuecomment-544826189Non-text part: text/html
