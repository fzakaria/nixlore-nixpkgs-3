From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: add libcxx to default LDFLAGS and CPPFLAGS on Darwin
Date: Tue, 06 Feb 2018 22:39:12 +0000
Message-ID: <34651.c363589665@nixpkgs.nixlore.dev>
In-Reply-To: <34651@nixpkgs.nixlore.dev>
References: <34651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34651#issuecomment-363589665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34651&attempt_id=4ade9973-c009-45d8-bf4c-0f957a8349b4)

Partial log (click to expand)
```
*** copying figures
** building package indices
** installing vignettes
** testing if installed package can be loaded
* DONE (rstan)
post-installation fixup
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/c3x239xfbsfiwjk3ajj5ffnns9qjp6qz-r-rstan-2.16.2
/nix/store/9pyb74nhgsii2z1mzicclbs15lr27nzm-R-3.4.3
/nix/store/c3x239xfbsfiwjk3ajj5ffnns9qjp6qz-r-rstan-2.16.2
```
