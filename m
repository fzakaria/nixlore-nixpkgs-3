From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.46 -> 0.47
Date: Sat, 18 Aug 2018 17:00:44 +0000
Message-ID: <45277.c414071987@nixpkgs.nixlore.dev>
In-Reply-To: <45277@nixpkgs.nixlore.dev>
References: <45277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45277#issuecomment-414071987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45277&attempt_id=c3db1dbe-496d-4cc2-9cb7-1d8309ea9478)

Attempted: hugo

Partial log (click to expand)
```
github.com/gohugoio/hugo/tpl/time
github.com/gohugoio/hugo/tpl/transform
github.com/gohugoio/hugo/tpl/strings
github.com/bep/go-tocss/scss/libsass
github.com/gohugoio/hugo/resource/tocss/scss
github.com/gohugoio/hugo/tpl/resources
github.com/gohugoio/hugo/tpl/tplimpl
github.com/gohugoio/hugo/hugolib
builder for '/nix/store/yhzjvms5972vxi73k48fqma2hkryhwb9-hugo-0.47.drv' failed with exit code 39
error: build of '/nix/store/yhzjvms5972vxi73k48fqma2hkryhwb9-hugo-0.47.drv' failed
```
