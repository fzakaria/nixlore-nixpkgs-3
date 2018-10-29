From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: provide repstopdf
Date: Mon, 29 Oct 2018 21:29:44 +0000
Message-ID: <49416.c434087578@nixpkgs.nixlore.dev>
In-Reply-To: <49416@nixpkgs.nixlore.dev>
References: <49416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49416#issuecomment-434087578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49416&attempt_id=263e5b22-4105-4927-899a-f21a1c22837e)

Attempted: texlive.combined.scheme-minimal, texlive.combined.scheme-full

Partial log (click to expand)
```
building '/nix/store/h93f1x2yirjji0d1ln0b9g47ahdw9nws-zxjatype.tar.xz.drv'...

trying https://cat3.de/texlive-2018/tlnet/archive/zxjatype.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  8408  100  8408    0     0  76436      0 --:--:-- --:--:-- --:--:-- 76436
building '/nix/store/mai3cg50lfr2m39gdn9kyihj587xys9f-texlive-zxjafont-0.4.drv'...
building '/nix/store/z4x38i2djxxcqr9qqkzspmyksvmycayd-texlive-zxjatype-0.6c.drv'...
cannot build derivation '/nix/store/s3n91q9qcgk7q8v4468g5byyqm0fkl5y-texlive-combined-full-2018.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bv9dav0h7kdrsl7s2vvxrv6cjfi08fya-texlive-combined-minimal-2018.drv', '/nix/store/s3n91q9qcgk7q8v4468g5byyqm0fkl5y-texlive-combined-full-2018.drv' failed
```
