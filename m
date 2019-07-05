From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-session-ui: 4.9.11 -> 4.9.12
Date: Fri, 05 Jul 2019 00:33:55 +0000
Message-ID: <63781.c508595410@nixpkgs.nixlore.dev>
In-Reply-To: <63781@nixpkgs.nixlore.dev>
References: <63781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63781#issuecomment-508595410
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But /etc/deepin/greeters.d is still hard coded in bin/deepin-greeter. So it should be replaced by by $out/etc/deepin/greeters.d.
> 
> It appears to be some sort of drop ins system and only used in one other place
> 
>     * https://github.com/linuxdeepin/dde-preload/blob/master/dde-preload.pro#L5
> 
> 
> Don't think it's actually used though so it should be fine to patch it like that.

Done in previous commit.
