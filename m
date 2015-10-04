From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker service: make storage driver optional
Date: Sun, 04 Oct 2015 13:54:09 +0000
Message-ID: <10217.c145351706@nixpkgs.nixlore.dev>
In-Reply-To: <10217@nixpkgs.nixlore.dev>
References: <10217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10217#issuecomment-145351706
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This essentially breaks all my deploynents where i'm using btrfs.

V ned., 4. okt. 2015 3:51 pop. je oseba Jaka Hudoklin <
jakahudoklin@gmail.com> napisala:

> Why did you make devicemapper default. Docker knows automatically which
> Driver to select in some cased, for example if running on btrfs it will
> select btrfs and devicemapper bad default anyway, overlayfs is bettet.
> Please fix.
>
> V ned., 4. okt. 2015 2:38 pop. je oseba Bjørn Forsman <
> notifications@github.com> napisala:
>
> > Alternative fix in master (5f17aeb
> > https://github.com/NixOS/nixpkgs/commit/5f17aeb4035057deb1840372f5a0a33098ce1e82)
> > and release 15.09 (ab0a464
> > https://github.com/NixOS/nixpkgs/commit/ab0a464e4b04773d48f14cf4cbb934eca3ef465c
> > ).
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/10217#issuecomment-145347568.
