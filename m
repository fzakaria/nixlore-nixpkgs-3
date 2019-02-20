From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Wed, 20 Feb 2019 13:21:34 +0000
Message-ID: <41340.c465571037@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-465571037
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat vcunat closed this in 9172c1e 4 hours ago

@vcunat @matthewbauer Should the above really have closed this issue?

`avoid running the same hook twice` sounds to me like at most a factor of 2x can be gained, which would mean the problem isn't really solved in general.

So it seems to me the real solution remains fixing GCC and other compilers to not turn response file contents into environment variables.

Reopening until somebody confirms otherwise.
