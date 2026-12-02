From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 02 Dec 2026 04:33:53 +0000
Message-ID: <376299.c7335034694@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-7335034694
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202043353.loQG_EiTQ6XIs9S6jfw5xEbDvazEBk9NQNvRJp2drlw@z>

> Some small tweaks I noticed.
> 
> Regarding `cache pm`, I can say from experience with `bun2nix` that if you use a custom program to manipulate the cache, you should be prepared for it to break on updates and require fixing relatively often. If the `cache pm` commands work then those would likely be less of a maintenance burden. The only downside I can see is that if upstream breaks those commands, there may not be an easy fix/it may require blocking a bun update till a further release or something like that.

It's not that there is a chance for it upon a new bun release to become unreproducible and invalidate the cache, see https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2754501190 for more info.
