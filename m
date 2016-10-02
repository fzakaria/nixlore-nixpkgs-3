From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Steam
Date: Sun, 02 Oct 2016 22:58:01 +0000
Message-ID: <13237.c251002121@nixpkgs.nixlore.dev>
In-Reply-To: <13237@nixpkgs.nixlore.dev>
References: <13237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13237#issuecomment-251002121
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to point anybody with the steam radeon problem: 

```
libGL error: unable to load driver: radeonsi_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: radeonsi
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
```

to [this comment](https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-239501421), as it has current info on how to solve it, while the info on the wiki is outdated.
