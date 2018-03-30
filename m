From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.kmsxx: fix build
Date: Fri, 30 Mar 2018 19:32:55 +0000
Message-ID: <38147.c377603946@nixpkgs.nixlore.dev>
In-Reply-To: <38147@nixpkgs.nixlore.dev>
References: <38147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38147#issuecomment-377603946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38147&attempt_id=e0f3f3ad-02a5-4cd8-9fdd-baea72869a21)

Attempted: kmsxx, python27Packages.kmsxx, python36Packages.kmsxx

Partial log (click to expand)
```
shrinking /nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10/bin/fbtest
shrinking /nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10/lib  /nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10
checking for references to /build in /nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10...
/nix/store/sabn95xd54yin0l4dxcxf8wpx9p9gw8s-kmsxx-2017-10-10
/nix/store/s1zq8zx90la2x9hf076l08kzp5ss5alm-kmsxx-2017-10-10
/nix/store/3fz2rgw93vlx4nki05ql7kpcsg7h5f0a-kmsxx-2017-10-10
```
