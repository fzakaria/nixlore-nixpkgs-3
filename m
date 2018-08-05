From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 1.8.9 -> 1.8.13
Date: Sun, 05 Aug 2018 14:35:03 +0000
Message-ID: <44487.c410524252@nixpkgs.nixlore.dev>
In-Reply-To: <44487@nixpkgs.nixlore.dev>
References: <44487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44487#issuecomment-410524252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44487&attempt_id=b8db5493-b0fa-48e0-bb72-225884a69209)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13/doc to /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13
shrinking /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13/sbin/haproxy
gzipping man pages under /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13/sbin
patching script interpreter paths in /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13
checking for references to /build in /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13...
moving /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13/sbin/* to /nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13/bin
/nix/store/czihwqwr5xg972hwzppm7yknwmm8slyd-haproxy-1.8.13
```
