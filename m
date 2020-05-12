From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Tue, 12 May 2020 14:49:23 +0000
Message-ID: <86957.c627393534@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#issuecomment-627393534
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't say that :)
> 
> ```
> $ uname -a && free -m
> Linux aarch64.nixos.community 4.19.109 #1-NixOS SMP Wed Mar 11 13:15:13 UTC 2020 aarch64 GNU/Linux
>               total        used        free      shared  buff/cache   available
> Mem:         128663       76490       28229         509       23943       50854
> Swap:             0           0           0
> ```

Wow, I had to edit my previous comment! But the thing is, I've seen many people troubleshooting blockbook on rpi. And obviously it always crashes on rocksdb due to insufficient RAM.

> However it is fine from my side to remove aarch64 since it fails to link against rocksdb.

I've reported  it to upstream but since aarch64 is not really supported, I'm afraid it won't get fixed anytime soon.
