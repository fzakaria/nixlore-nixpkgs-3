From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Mon, 26 Feb 2018 05:02:54 +0000
Message-ID: <35636.c368390919@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-368390919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35636&attempt_id=37c5a957-53ac-44ce-9fe9-ff8ca2cc9941)

Partial log (click to expand)
```
trying https://github.com/kripken/emscripten/archive/1.37.34.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0    211      0 --:--:-- --:--:-- --:--:--   212
100 32.1M    0 32.1M    0     0  1776k      0 --:--:--  0:00:18 --:--:-- 2095k
unpacking source archive /private/tmp/nix-build-source.drv-0/1.37.34.tar.gz
copying path '/nix/store/fvw6b4kzw10hyfj4njwfxpxbldln171p-emscripten-fastcomp-wrapper-1.37.16' from 'https://cache.nixos.org'...
copying path '/nix/store/qjx6hyzg2fmn2psnjnpjxmw4zyy71izz-emscriptenfastcomp' from 'https://cache.nixos.org'...
building '/nix/store/29g20qrk06wr2zxwycv6z66lc8k3x8i2-emscripten-1.37.34.drv'...
/nix/store/1030pf5aly11mvq117jicnvxajgzi550-emscripten-1.37.34
```
