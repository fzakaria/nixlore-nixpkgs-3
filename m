From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add collectd module
Date: Wed, 17 Sep 2014 18:16:56 +0000
Message-ID: <4056.c55936840@nixpkgs.nixlore.dev>
In-Reply-To: <4056@nixpkgs.nixlore.dev>
References: <4056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4056#issuecomment-55936840
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of user services. We don't have official implementation of that
yet, but i have made one: https://github.com/kiberpipa/nix-rehash and if
paths are variable, many services work out of the box.
On Sep 17, 2014 8:11 PM, "Bjørn Forsman" notifications@github.com wrote:

> @offlinehacker https://github.com/offlinehacker, IMHO, don't bother
> with reverting, just continue improving upon what's in master.
> 
> Btw, I'm still wondering why you want a pidFile option instead of just
> hardcoding /run/...?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4056#issuecomment-55935937.
