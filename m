From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vym: 2.6.11 -> 2.7.0
Date: Sun, 17 Nov 2019 22:02:39 +0000
Message-ID: <73483.c554792350@nixpkgs.nixlore.dev>
In-Reply-To: <73483@nixpkgs.nixlore.dev>
References: <73483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73483#issuecomment-554792350
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 17 Nov 2019 09:46:33 -0800, rys ostrovid <notifications@github.com> wrote:
> > > Please add also `wrapQtAppsHook` in `nativeBuildInputs` or the executable probably won't run properly. The underlying issue is described in [this manual section](https://hydra.nixos.org/build/96804884/download/1/nixpkgs/manual.html#sec-language-qt).
> >
> > No need for worrying about wrapping ourselves, that's why this uses mkDerivation from the qt set.
> >
> > From the manual you linked:
> >
> > > . If you cannot use mkDerivation or mkDerivationWith above, include wrapQtAppsHook
>
> Ok. I'm sorry, if I caused any hassle.

Not at all, we're all trying to ensure this works well for everyone :).

>
> Concerning that I only have a screenshot of the release notes window, which pops up after starting vym the first time:
>
> ![vym_unstable](https://user-images.githubusercontent.com/1859691/69011417-6db54100-096a-11ea-869b-e78851a3330c.png)

!!

Wow--so I grabbed the update in June
(eep sorry for not seeing it into a PR myself, and sooner!)
so I very likely completely forgot about this message.

I poked at the code repository, and indeed v2.7.0 is tagged
but there's no 2.7.1 tag?? (what code is in that tarball?! haha)

Thanks for bringing this up-- sounds like we should be on 2.7.0!

>
>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/73483#issuecomment-554769073Non-text part: text/html
