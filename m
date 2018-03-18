From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.36
Date: Sun, 18 Mar 2018 02:44:05 +0000
Message-ID: <37284.c373968636@nixpkgs.nixlore.dev>
In-Reply-To: <37284@nixpkgs.nixlore.dev>
References: <37284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37284#issuecomment-373968636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37284&attempt_id=c9d501dd-1ddf-40be-b7c0-b445d376285f)

Attempted: emscripten

Partial log (click to expand)
```
trying https://github.com/kripken/emscripten/archive/1.37.36.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0   1114      0 --:--:-- --:--:-- --:--:--  1104
100 32.1M    0 32.1M    0     0  8774k      0 --:--:--  0:00:03 --:--:-- 11.1M
unpacking source archive /build/1.37.36.tar.gz
copying path '/nix/store/p1ng6h4mpdjp9485wpn6k3k2sb29d99x-emscripten-fastcomp-wrapper-1.37.16' from 'https://cache.nixos.org'...
copying path '/nix/store/rav1h0bicccrn9mrfhn96yfxqdn0ia6z-emscriptenfastcomp' from 'https://cache.nixos.org'...
building '/nix/store/lrd4wvdmi0r5gjn96ig1sbyig0ydvf1g-emscripten-1.37.36.drv'...
/nix/store/yfy594rfgcbk7qyf94wyx2ychjkzi2xj-emscripten-1.37.36
```
