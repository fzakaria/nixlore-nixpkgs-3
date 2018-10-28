From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.47.1 -> 0.49.2
Date: Sun, 28 Oct 2018 21:14:14 +0000
Message-ID: <49178.c433742027@nixpkgs.nixlore.dev>
In-Reply-To: <49178@nixpkgs.nixlore.dev>
References: <49178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49178#issuecomment-433742027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49178&attempt_id=b3824542-4942-41d1-934f-7526f457ce27)

Attempted: hugo

Partial log (click to expand)
```
runtime.main()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/runtime/proc.go:201 +0x204 fp=0x4000871fd0 sp=0x4000871f90 pc=0x39614
runtime.goexit()
        /nix/store/r2v4zhhdlgakyjj902lrykdzchwvahh6-go-1.11/share/go/src/runtime/asm_arm64.s:1114 +0x4 fp=0x4000871fd0 sp=0x4000871fd0 pc=0x61f34
github.com/nicksnyder/go-i18n/i18n/translation
github.com/eknkc/amber
github.com/miekg/mmark
github.com/muesli/smartcrop
builder for '/nix/store/v4dp1hzqr3j43ccamzk49cw1y9ni9lrp-hugo-0.49.2.drv' failed with exit code 47
error: build of '/nix/store/v4dp1hzqr3j43ccamzk49cw1y9ni9lrp-hugo-0.49.2.drv' failed
```
