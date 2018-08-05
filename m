From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Sun, 05 Aug 2018 21:34:08 +0000
Message-ID: <29441.c410549728@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-410549728
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It probably should be checking with the shell it's going to use, just for complete correctness sake.

Yeah, but that shell is `ash` from `busybox` and I don't see it mentioning `-n` option anywhere in the docs.

> Just validated, works on my machine™ when applied on top of current `nixos-unstable` (even though there were no doubts about it).

Thanks! Independent validation is a good thing regardless.

So, @matthewbauer @rnhmjoj @abbradar, can we merge this yet? This is more than a year old already.
