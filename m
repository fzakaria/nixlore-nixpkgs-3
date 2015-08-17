From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: improvements.
Date: Mon, 17 Aug 2015 11:20:59 +0000
Message-ID: <9232.c131785136@nixpkgs.nixlore.dev>
In-Reply-To: <9232@nixpkgs.nixlore.dev>
References: <9232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9232#issuecomment-131785136
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c : I had a look at the resulting `*.desktop` and it seem to already use refer to
`libreoffice --calc`.

Ubuntu seems to also define shorter `localc`, `lowriter`, etc cli aliases which aren't present by
default. However I'm not sure that it would bring much more convenience here.

@bjornfor : Indeed for the NOOP. Never realized that. How about I expend an expression there
so that it give us a single point of control for both the name of the `libreoffice` alias and reference
to it through `*.desktop` files?
