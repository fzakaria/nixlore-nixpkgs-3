From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4cplus: 1.2.0 -> 2.0.2
Date: Mon, 10 Sep 2018 22:28:49 +0000
Message-ID: <46233.c420082525@nixpkgs.nixlore.dev>
In-Reply-To: <46233@nixpkgs.nixlore.dev>
References: <46233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46233#issuecomment-420082525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46233&attempt_id=d188bd45-bbe9-46c8-8377-a7110fac89ec)

Attempted: kea

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-kea-1.4.0.drv-0/kea-1.4.0/m4macros'
make[1]: Leaving directory '/private/tmp/nix-build-kea-1.4.0.drv-0/kea-1.4.0/m4macros'
post-installation fixup
gzipping man pages under /nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/lib  /nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/bin  /nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/sbin
patching script interpreter paths in /nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0
/nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/sbin/keactrl: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/sbin/kea-admin: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
moving /nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/sbin/* to /nix/store/wl30wdk491wjibg8l8xagqgffdmgz85x-kea-1.4.0/bin
```
