From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.42.1 -> 0.46
Date: Thu, 02 Aug 2018 18:30:28 +0000
Message-ID: <44363.c410024532@nixpkgs.nixlore.dev>
In-Reply-To: <44363@nixpkgs.nixlore.dev>
References: <44363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44363#issuecomment-410024532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44363&attempt_id=60bc7236-ef61-4e45-a5b8-5478271564da)

Attempted: hugo

Partial log (click to expand)
```
github.com/gohugoio/hugo/tpl/time
github.com/gohugoio/hugo/tpl/images
github.com/gohugoio/hugo/tpl/transform
github.com/gohugoio/hugo/tpl/collections
github.com/bep/go-tocss/scss/libsass
github.com/gohugoio/hugo/resource/tocss/scss
github.com/gohugoio/hugo/tpl/resources
github.com/gohugoio/hugo/tpl/tplimpl
builder for '/nix/store/qyn314chg364bbn4q95qjaz929zplzqw-hugo-0.46.drv' failed with exit code 17
error: build of '/nix/store/qyn314chg364bbn4q95qjaz929zplzqw-hugo-0.46.drv' failed
```
