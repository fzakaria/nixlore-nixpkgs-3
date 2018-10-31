From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: remove obsolete dependencies
Date: Wed, 31 Oct 2018 17:19:02 +0000
Message-ID: <49536.c434773722@nixpkgs.nixlore.dev>
In-Reply-To: <49536@nixpkgs.nixlore.dev>
References: <49536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49536#issuecomment-434773722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49536&attempt_id=64928639-59b1-4814-b101-14c030a460f1)

Attempted: hugo

Partial log (click to expand)
```
github.com/alecthomas/chroma/lexers/t
github.com/gohugoio/hugo/langs
github.com/gohugoio/hugo/hugolib/filesystems
github.com/alecthomas/chroma/lexers/d
github.com/alecthomas/chroma/lexers/c
github.com/alecthomas/chroma/lexers/h
github.com/alecthomas/chroma/lexers/s
github.com/gohugoio/hugo/transform/metainject
builder for '/nix/store/5lwmcr1y2801hq9f985hc5lis3xixvxa-hugo-0.50.drv' failed with exit code 50
error: build of '/nix/store/5lwmcr1y2801hq9f985hc5lis3xixvxa-hugo-0.50.drv' failed
```
