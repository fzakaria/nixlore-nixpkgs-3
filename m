From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: add linux keyring support
Date: Mon, 20 Aug 2018 03:05:06 +0000
Message-ID: <45360.c414185002@nixpkgs.nixlore.dev>
In-Reply-To: <45360@nixpkgs.nixlore.dev>
References: <45360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45360#issuecomment-414185002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45360&attempt_id=a6515435-401a-413c-9359-e0acdea8b100)

Attempted: krb5

Partial log (click to expand)
```
shrinking /nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/bin/ktutil
shrinking /nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/bin/ksu
shrinking /nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/bin/kdestroy
/nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip is /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip
stripping (with command /nix/store/n46a0fr3h4nhj5rhg557ly7idmxpmrjq-binutils-2.30/bin/strip and flags -S) in /nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/lib  /nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/bin
patching script interpreter paths in /nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev
/nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/bin/compile_et: interpreter directive changed from "/bin/sh" to "/nix/store/yjlyjaq76a61w48ky4x0hs5kmwzh9kwn-bash-4.4-p23/bin/sh"
/nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/bin/krb5-config: interpreter directive changed from "/bin/sh" to "/nix/store/yjlyjaq76a61w48ky4x0hs5kmwzh9kwn-bash-4.4-p23/bin/sh"
/nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev/bin/k5srvutil: interpreter directive changed from "/bin/sh" to "/nix/store/yjlyjaq76a61w48ky4x0hs5kmwzh9kwn-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nlb81bxzi5r465pw9wzsbnkdkkgjgpzl-krb5-1.15.2-dev...
```
