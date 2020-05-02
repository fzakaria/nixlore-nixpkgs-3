From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Sat, 02 May 2020 06:05:29 +0000
Message-ID: <86376.c622689335@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-622689335
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused - what do you mean by
> 
> > I suppose go would not change its formatting to not causes diffs in version control.

Sorry I mean `./vendor/modules.txt`. I could imagine if the go people ever need a new feature they might break with this file, which would result in a new `modules.txt` and a checksum.
