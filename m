From: "blakesweeney" <blakesweeney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Fri, 07 Oct 2016 22:53:29 +0000
Message-ID: <18067.c252379638@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-252379638
X-GitHub-Login: blakesweeney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking into the `gcc` issue a bit (I wanted to install `dub`). I saw hydra is showing the same failure that I have been getting. I found this: https://superuser.com/questions/995360/missing-usr-include-in-os-x-el-capitan it suggests running `xcode-select --install` prior to trying to compile `gcc`. I tried it and it fixed my issue with compiling `gcc` and `dub`. It's probably worthwhile to try this on hydra and see what works afterwards.
