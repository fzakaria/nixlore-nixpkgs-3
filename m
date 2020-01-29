From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Wed, 29 Jan 2020 17:20:54 +0000
Message-ID: <78628.c579865699@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-579865699
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The IDs don't need to be fixed. [...]
> 
> Whenever the IDs change, the file ownership won't match anymore. I think ownership can be force-changed by switching to "e" rule in tmpfiles, but overall I wonder about cost/benefit ratio.

If `CacheDirectory` is used than systemd should take care of fixing the ownership.
