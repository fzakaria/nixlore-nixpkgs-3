From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.5 -> 1.11.3
Date: Wed, 12 Sep 2018 13:43:56 +0000
Message-ID: <46573.c420653098@nixpkgs.nixlore.dev>
In-Reply-To: <46573@nixpkgs.nixlore.dev>
References: <46573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46573#issuecomment-420653098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46573&attempt_id=9115f1f7-5932-4780-9d53-afa367ff460e)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/q17786b5b5zfbvrmxf7jmiy55xy8rifn-kubernetes-1.11.3-man
checking for references to /build in /nix/store/q17786b5b5zfbvrmxf7jmiy55xy8rifn-kubernetes-1.11.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/cqqs70riij9k63pklbq8a5i2f1abjlc7-kubernetes-1.11.3-pause
shrinking /nix/store/cqqs70riij9k63pklbq8a5i2f1abjlc7-kubernetes-1.11.3-pause/bin/pause
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqqs70riij9k63pklbq8a5i2f1abjlc7-kubernetes-1.11.3-pause/bin
patching script interpreter paths in /nix/store/cqqs70riij9k63pklbq8a5i2f1abjlc7-kubernetes-1.11.3-pause
checking for references to /build in /nix/store/cqqs70riij9k63pklbq8a5i2f1abjlc7-kubernetes-1.11.3-pause...
/nix/store/fn5liqgvy3yjq77jksp2y8ajanqclnyc-kubernetes-1.11.3
```
