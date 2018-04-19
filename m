From: "tlevine" <tlevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: reports are displayed as HTML text rather than being rendered
Date: Thu, 19 Apr 2018 14:20:56 +0000
Message-ID: <14105.c382755026@nixpkgs.nixlore.dev>
In-Reply-To: <14105@nixpkgs.nixlore.dev>
References: <14105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14105#issuecomment-382755026
X-GitHub-Login: tlevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

John Ralls has responded to my inquiry:
> > On Mar 31, 2018, at 11:18 AM, Thomas Levine <_@thomaslevine.com> wrote:
> >
> > We have managed to package GNUCash in Nix such that reports are rendered
> > as text rather than HTML. That is, the HTML source code is displayed as
> > text rather than as rendered tables and lines and styled text.
> > https://github.com/NixOS/nixpkgs/issues/14105
> >
> > Does anyone have ideas of what we have done wrong?

> I'd have to guess that you're not getting webkit properly integrated or that there's something wrong with the webkit build. Start by looking closely at the build output for libgncmodule-html.
>
> Regards,
> John Ralls

I suggest that the next step is to follow Mr. Ralls's suggestion.
That said, I personally will not look further at the GNUCash packaging
at the moment.
