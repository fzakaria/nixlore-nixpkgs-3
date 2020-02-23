From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: 1.1 -> 1.3
Date: Sun, 23 Feb 2020 23:45:08 +0000
Message-ID: <79174.c590130896@nixpkgs.nixlore.dev>
In-Reply-To: <79174@nixpkgs.nixlore.dev>
References: <79174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-590130896
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > julia test failed
> 
> This looks like it this issue: [JuliaLang/julia#32377](https://github.com/JuliaLang/julia/issues/32377)
> The workaround seems to be to use multiple threads to build the julia. How many threads are you using to build it?
> Alternatively we can think about skipping that particular test, although I don't know who from the top of my hat.

I didn't change the default setting of julia_1.3. So I guess the default thread number was one. Do I need
modify julia_1.3.nix  to set multiple threads ?  or which arguments I can set to skip the particular test?
