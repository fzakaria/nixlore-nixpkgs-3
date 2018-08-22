From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.3 -> 2.3.4
Date: Wed, 22 Aug 2018 21:08:31 +0000
Message-ID: <45482.c415180730@nixpkgs.nixlore.dev>
In-Reply-To: <45482@nixpkgs.nixlore.dev>
References: <45482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45482#issuecomment-415180730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45482&attempt_id=1aa2c270-94c1-4d04-bf1d-00de556952c6)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4/bin/keepassxc-cli
shrinking /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4/bin/keepassxc-proxy
shrinking /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4/bin/keepassxc
gzipping man pages under /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4/lib  /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4/bin
patching script interpreter paths in /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4
checking for references to /build in /nix/store/vj3qyb6fl1dncajhiqg5mpphki7hqdgr-keepassxc-2.3.4...
postPatchMkspecs
postPatchMkspecs
```
