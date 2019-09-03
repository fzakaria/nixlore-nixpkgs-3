From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-utils: init at 4.10
Date: Tue, 03 Sep 2019 15:26:34 +0000
Message-ID: <67836.c527509591@nixpkgs.nixlore.dev>
In-Reply-To: <67836@nixpkgs.nixlore.dev>
References: <67836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67836#issuecomment-527509591
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It moves the files, and then creates a symlink from sbin to bin so that things don't break. Is this a problem?
> 
> Ahh, I forgot it was a `buildEnv`. So what happens is it works properly individually, but when they get merged with `buildEnv` `sbin` becomes an actual directory with symlinks to symlinks.
> I think that's kinda messy for `coreboot-utils`, can you prune that away?

Sure, done.
