From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.49.2 -> 0.50
Date: Wed, 31 Oct 2018 17:47:10 +0000
Message-ID: <49525.c434783933@nixpkgs.nixlore.dev>
In-Reply-To: <49525@nixpkgs.nixlore.dev>
References: <49525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49525#issuecomment-434783933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49525&attempt_id=ed57a605-b3e3-45e6-83ad-0e724ccd4437)

Attempted: hugo

Partial log (click to expand)
```
github.com/gohugoio/hugo/tpl/cast
github.com/gohugoio/hugo/tpl/math
github.com/gohugoio/hugo/tpl/partials
github.com/gohugoio/hugo/tpl/images
github.com/gohugoio/hugo/tpl/collections
github.com/gohugoio/hugo/resource/tocss/scss
github.com/gohugoio/hugo/tpl/resources
github.com/gohugoio/hugo/tpl/tplimpl
builder for '/nix/store/c2i6iw5rk2kdzgr5crxr9ikn2kl7x3gm-hugo-0.50.drv' failed with exit code 47
error: build of '/nix/store/c2i6iw5rk2kdzgr5crxr9ikn2kl7x3gm-hugo-0.50.drv' failed
```
