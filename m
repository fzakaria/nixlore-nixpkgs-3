From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: add missing perl dependencies for latexindent
Date: Sat, 11 May 2019 00:25:31 +0000
Message-ID: <59537.c491463411@nixpkgs.nixlore.dev>
In-Reply-To: <59537@nixpkgs.nixlore.dev>
References: <59537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59537#issuecomment-491463411
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 10 May 2019 05:48:14 -0700, Dmitry Kalinkin <notifications@github.com> wrote:
> @dtzWill Yes, it is needed. When doing the original #54518 I initially tried to add things manually, but there were too many needed "higher order" dependencies, so I had to go for `lib.closePropagation` there.

D'oh, okay.  Thanks and +1 for only propagating them reluctantly
when other efforts were insufficient :).

For now I've kludged it locally which seems to have
fixed my problem but it's not really suitable otherwise.

( 986fcbc6480ce7a9dbb88a58f113580fcab4011a for the curious)

Hopefully the recent efforts re:managing perl deps will improve things,
some of the shebang lines we create are just silly :D.

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/59537#issuecomment-491276726Non-text part: text/html
