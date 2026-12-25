From: "marol75" <marol75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnustep (unar)
Date: Fri, 25 Dec 2026 22:41:37 +0000
Message-ID: <607207.c8078183526@nixpkgs.nixlore.dev>
In-Reply-To: <607207@nixpkgs.nixlore.dev>
References: <607207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607207#issuecomment-8078183526
X-GitHub-Login: marol75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but I didn't get about commit, changes. How can I apply it? 
I have the same issue after I tried to update my laptop, I've got 
```
configure error: Your compiler does not appear to implement the -fconstant-string-class option needed for support of strings. Please check for a more recent version or consider using --enable-nxconstantstring
error: Cannot build 'nix/store/bz8a02b8mqw29pkqzivck9hpry1m407l-gnustep-base-1.29.0.drv'
Reason: builder failed with exit code 1.
```

I tried to check logs, by running nix log nix/store/blablabla-gnustep-base-1.29.0.drv, but it showed me the same issue about compiler.

Please, help me to fix this problem, I can't update my laptop.
