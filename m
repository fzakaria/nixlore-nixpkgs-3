From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: remove obsolete dependencies
Date: Wed, 31 Oct 2018 17:07:21 +0000
Message-ID: <49536.c434769397@nixpkgs.nixlore.dev>
In-Reply-To: <49536@nixpkgs.nixlore.dev>
References: <49536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49536#issuecomment-434769397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49536&attempt_id=4ce84e29-e422-415d-b687-a0c234d85399)

Attempted: hugo

Partial log (click to expand)
```
cmd/compile/internal/gc.(*importReader).typ(0x400056f100, 0x40004a95c0)
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/cmd/compile/internal/gc/iimport.go:484 +0x30
cmd/compile/internal/gc.(*importReader).typ1(0x400056f100, 0x400056f100)
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/cmd/compile/internal/gc/iimport.go:544 +0x530
...additional frames elided...
github.com/gohugoio/hugo/hugofs
github.com/gohugoio/hugo/hugolib/filesystems
github.com/alecthomas/chroma/lexers/c
builder for '/nix/store/5lwmcr1y2801hq9f985hc5lis3xixvxa-hugo-0.50.drv' failed with exit code 59
error: build of '/nix/store/5lwmcr1y2801hq9f985hc5lis3xixvxa-hugo-0.50.drv' failed
```
