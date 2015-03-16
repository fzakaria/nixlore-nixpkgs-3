From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs: support for HaskellNG
Date: Mon, 16 Mar 2015 18:00:15 +0000
Message-ID: <6786.c81844874@nixpkgs.nixlore.dev>
In-Reply-To: <6786@nixpkgs.nixlore.dev>
References: <6786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6786#issuecomment-81844874
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sources are publicly available: https://downloads.haskell.org/~ghc/7.10.1-rc3/. The download works fine here:

```
$ nix-build -o /tmp/haskell ~/.nix-defexpr -A haskell-ng.packages.ghc7101.ghc.src 
these derivations will be built:
  /nix/store/9x7hq69myrp77dalpd6xrf0jfkyvpg0v-ghc-7.10.0.20150315-src.tar.bz2.drv
building path(s) ‘/nix/store/2vmfr2m04r8vxd7hvvmr64d3dciglksi-ghc-7.10.0.20150315-src.tar.bz2’

trying https://downloads.haskell.org/~ghc/7.10.1-rc3/ghc-7.10.0.20150315-src.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 13.2M  100 13.2M    0     0  4679k      0  0:00:02  0:00:02 --:--:-- 4823k
/nix/store/2vmfr2m04r8vxd7hvvmr64d3dciglksi-ghc-7.10.0.20150315-src.tar.bz2
```
