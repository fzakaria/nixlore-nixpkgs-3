From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 15:03:29 +0000
Message-ID: <38727.c381164294@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381164294
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well…
```
env -i PATH=$PATH HOME=$HOME DISPLAY=$DISPLAY LANG=en_US.UTF-8 pwsafe
```
(I guess for differential diagnostics it would be nice to compare results from @mrkkrp and @xeji …)
