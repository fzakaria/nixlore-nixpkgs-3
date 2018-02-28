From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: 20171102 -> 20180214
Date: Wed, 28 Feb 2018 02:49:31 +0000
Message-ID: <35950.c369103399@nixpkgs.nixlore.dev>
In-Reply-To: <35950@nixpkgs.nixlore.dev>
References: <35950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35950#issuecomment-369103399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35950&attempt_id=fe04d7db-0ea6-4d9a-84db-d66f0412fcb3)

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   151    0   151    0     0    272      0 --:--:-- --:--:-- --:--:--   271
copying path '/nix/store/ljzc4py011pgxwh9br6p7j9n3ksyravp-at-spi2-atk-2.26.1' from 'https://cache.nixos.org'...
copying path '/nix/store/x7ghihl0fj37dda4yj51xh47q8fciwlj-gtk+3-3.22.26-dev' from 'https://cache.nixos.org'...
100 14.2M    0 14.2M    0     0  1659k      0 --:--:--  0:00:08 --:--:-- 3881k
unpacking source archive /private/tmp/nix-build-source.drv-0/20180214.tar.gz
output path '/nix/store/vka0fr2gw6s41llcz2iy25h0cx9q04nw-source' has r:sha256 hash '0n63gq3f158hrb8jr57nll961wm6l97jvdlnraq89f644p5kc8zx' when '0lsp5cmq5wdqw6vyh6hqqrshgpzxfj8dx87l7qdlgrk73dajjmki' was expected
cannot build derivation '/nix/store/xhdfmdkb98ll52zwn0kqh631lrhcr0hn-papirus-icon-theme-20180214.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xhdfmdkb98ll52zwn0kqh631lrhcr0hn-papirus-icon-theme-20180214.drv' failed
```
