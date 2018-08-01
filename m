From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Wed, 01 Aug 2018 02:05:11 +0000
Message-ID: <44186.c409424878@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-409424878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=80ec8ac0-8713-4e1d-a651-ed64a149bfb6)

Attempted: libuv, xcbuild

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.objc4

Partial log (click to expand)
```
building '/nix/store/28150j8mkcz4ay8zmn64d3jjhqv1xgin-SDKs.drv'...
building '/nix/store/ymxygrpa21nfjxrdj3lb000r965w71jr-Toolchains.drv'...
building '/nix/store/98kqlk6iq2v7z8zx9czkv80f1ya68857-Platforms.drv'...
building '/nix/store/fb0jbv1jf1ign2fvvkxs2l0r4k69dby7-xcrun.drv'...
building '/nix/store/5zf2j4i088x50acnhxi3sr2rng7x9nqd-xcodebuild-0.1.2-pre.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/z844pw4bkn2aypd1wj99r527ng287v7q-xcodebuild-0.1.2-pre
patching script interpreter paths in /nix/store/z844pw4bkn2aypd1wj99r527ng287v7q-xcodebuild-0.1.2-pre
checking for references to /build in /nix/store/z844pw4bkn2aypd1wj99r527ng287v7q-xcodebuild-0.1.2-pre...
/nix/store/y36n3hmfz9nnx3ljix07yzd091x9lvf3-libuv-1.21.0
/nix/store/z844pw4bkn2aypd1wj99r527ng287v7q-xcodebuild-0.1.2-pre
```
