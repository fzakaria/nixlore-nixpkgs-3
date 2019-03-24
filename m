From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Sun, 24 Mar 2019 15:47:28 +0000
Message-ID: <57036.c475971353@nixpkgs.nixlore.dev>
In-Reply-To: <57036@nixpkgs.nixlore.dev>
References: <57036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036#issuecomment-475971353
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ardumont how do you feel about something like this?
> master...aanderse:minidlna See
> https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md
> by @Infinisil for reference.

That sounds about right and way more sustainable in the long run indeed.

Thanks for the pointer, I understand the current limitations. I'm not
sure i understood all the points described in the document referred to
though (i'd need another pass ;).

In any case, one remark in the current context, the mediaDirs option
could be dropped altogether.  That'd simplify a lot the derivation
(well the `let configFile` definition at least).

To demonstrate that this specific option can be repeated, i suppose
adding 2 media dirs in the literal examples would help.

I imagine you kept it for backward compabibility ;)
