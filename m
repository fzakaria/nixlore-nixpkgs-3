From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: Use official release tarballs, fix version.
Date: Thu, 26 Apr 2018 19:34:25 +0000
Message-ID: <39556.c384763848@nixpkgs.nixlore.dev>
In-Reply-To: <39556@nixpkgs.nixlore.dev>
References: <39556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39556#issuecomment-384763848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39556&attempt_id=7fe9178c-364e-4858-aad5-cef58eea75e6)

Attempted: procps-ng

Partial log (click to expand)
```
shrinking /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/bin/watch
shrinking /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/bin/top
shrinking /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/sbin/sysctl
gzipping man pages under /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/share/man/
strip is /nix/store/jfnxjmhyjin5h5mz8w26g9mq0x8gy5kg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/lib  /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/bin  /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/sbin
patching script interpreter paths in /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14
checking for references to /build in /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14...
moving /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/sbin/* to /nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14/bin
/nix/store/xyg58x7mb11y4aidq82ix0i30qxywal3-procps-3.3.14
```
