From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptables: 1.8.2 -> 1.8.3, libnftnl: 1.1.2 -> 1.1.3
Date: Fri, 31 May 2019 03:49:01 +0000
Message-ID: <62188.c497565159@nixpkgs.nixlore.dev>
In-Reply-To: <62188@nixpkgs.nixlore.dev>
References: <62188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62188#issuecomment-497565159
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually did check, see commit message for methodology:

>drop patches included in 1.8.3 (all of them)
>  (checked each via `git tag --contains $rev`)

Happily all patches were from upstream so checking commits this way was easy.
I.. suppose this may not be robust to situation where they were reverted (??)
but I'm not sure it's clear we should or shouldn't revert in such a case without further investigation anyway :3.

If there's a better way or a more thorough investigation is called for, LMK o7.
