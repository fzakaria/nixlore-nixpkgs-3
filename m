From: "commandodev" <commandodev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.50 -> 0.54.0
Date: Thu, 14 Mar 2019 12:49:01 +0000
Message-ID: <55915.c472838450@nixpkgs.nixlore.dev>
In-Reply-To: <55915@nixpkgs.nixlore.dev>
References: <55915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55915#issuecomment-472838450
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be working for me:

```
github.com/gohugoio/hugo/tpl/tplimpl/embedded
github.com/gohugoio/hugo/tpl/tplimpl/embedded/generate
github.com/gohugoio/hugo/parser/metadecoders
# github.com/gohugoio/hugo/parser/metadecoders
go/src/github.com/gohugoio/hugo/parser/metadecoders/decoder.go:45:9: undefined: strings.Builder
github.com/gohugoio/hugo/parser/metadecoders
# github.com/gohugoio/hugo/parser/metadecoders
go/src/github.com/gohugoio/hugo/parser/metadecoders/decoder.go:45:9: undefined: strings.Builder
github.com/gohugoio/hugo/transform
github.com/gohugoio/hugo/parser/metadecoders
# github.com/gohugoio/hugo/parser/metadecoders
go/src/github.com/gohugoio/hugo/parser/metadecoders/decoder.go:45:9: undefined: strings.Builder
github.com/gohugoio/hugo/parser/metadecoders
# github.com/gohugoio/hugo/parser/metadecoders
go/src/github.com/gohugoio/hugo/parser/metadecoders/decoder.go:45:9: undefined: strings.Builder
github.com/gohugoio/hugo/transform/urlreplacers
github.com/gohugoio/hugo/watcher
builder for '/nix/store/vi4z60d2bmvxnndnsm0lz9yqr7wz550i-hugo-0.54.0.drv' failed with exit code 62
cannot build derivation '/nix/store/mrjkq8dambn9qavjd96621crc8q97sm7-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gx96jidq831scniqnbdqk5xh43sc26dq-nixos-system-xps15-18.03.133389.b551f89e256.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gx96jidq831scniqnbdqk5xh43sc26dq-nixos-system-xps15-18.03.133389.b551f89e256.drv' failed
```
