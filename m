From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accelio: fix i686-linux build
Date: Mon, 31 Aug 2015 04:52:32 +0000
Message-ID: <9570.c136251502@nixpkgs.nixlore.dev>
In-Reply-To: <9570@nixpkgs.nixlore.dev>
References: <9570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136251502
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will, once I get it right.
On Aug 31, 2015 12:51 AM, "William A. Kennington III" <
notifications@github.com> wrote:

> You should try and get this upstreamed if not already.
>
> On Sun, Aug 30, 2015, 21:48 Daniel Fox Franke notifications@github.com
> wrote:
>
> > Most of those things I changed from %lu to %llu actually need to be
> > changed to PRIu64 (a macro from <inttypes.h>) to be portable. I'll fix it
> > tomorrow.
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136250979.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136251441.
