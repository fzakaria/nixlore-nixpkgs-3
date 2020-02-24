From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mate.mate-themes: 3.22.20 -> 3.22.21
Date: Mon, 24 Feb 2020 11:25:10 +0000
Message-ID: <80925.c590276119@nixpkgs.nixlore.dev>
In-Reply-To: <80925@nixpkgs.nixlore.dev>
References: <80925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80925#issuecomment-590276119
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see there's some icon themes here
> 
> ```
> ContrastHigh  mate  mate-black
> ```
> 
> one of which`ContrastHigh` you generate an icon cache for.
> You'll need to set `dontDropIconThemeCache = true;` so the gtk setup hook doesn't remove it.

Done.

> Should we generate icon cache's for the other icon themes as well?

I suppose no, because they are cursors only.
