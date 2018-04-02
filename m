From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.8.0 -> 2.8.1
Date: Mon, 02 Apr 2018 19:58:43 +0000
Message-ID: <38348.c378026714@nixpkgs.nixlore.dev>
In-Reply-To: <38348@nixpkgs.nixlore.dev>
References: <38348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38348#issuecomment-378026714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38348&attempt_id=a7e681e4-af6f-4482-8fa9-a4e5d4e606eb)

Attempted: http-parser

Partial log (click to expand)
```
cannot build derivation '/nix/store/hv0licjzdx3jmdywdjd830vrydqbfgid-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/7mq5vk1ch577wx2vghdzjgrhccba0046-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jq1y49miypgx1ag7srsa4svg7y7q94ca-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qx40cw37jy1a0xmpl6vlxrxj11b4zm0m-python-2.7.14.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7r62hk489scv9ri17nl72mzz0mll06vy-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bkpwd0mfi2h3ijqk49svmcd18yhmg35r-python2.7-bootstrapped-pip-9.0.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/r51bw9a4rg7m1mf28c4cyj9vckjbq8bw-python2.7-setuptools-38.4.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zf1s66vqxid2rhp9kc1lsss25jb2m6i9-python2.7-gyp-2015-06-11.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/l9l78lpnsfcl5h1ylp1nq14v9nsm67xx-http-parser-2.8.1.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/l9l78lpnsfcl5h1ylp1nq14v9nsm67xx-http-parser-2.8.1.drv' failed
```
