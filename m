From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xss-lock: specify a default locker
Date: Sat, 05 Jan 2019 13:22:25 +0000
Message-ID: <53404.c451654927@nixpkgs.nixlore.dev>
In-Reply-To: <53404@nixpkgs.nixlore.dev>
References: <53404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53404#issuecomment-451654927
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what the is the compromise between UX and closure-size? 

I would recommend non-fancy  `i3lock` as default.
`slock` (my personal favorite) is very light but it's a suckless.org tool - "to configure, edit config.h and recompile" - probably not what most users want.
`xlockmore` looks and feels a little outdated.
