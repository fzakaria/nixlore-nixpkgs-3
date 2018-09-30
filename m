From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.11.3 -> 1.12.0
Date: Sun, 30 Sep 2018 16:57:06 +0000
Message-ID: <47560.c425734905@nixpkgs.nixlore.dev>
In-Reply-To: <47560@nixpkgs.nixlore.dev>
References: <47560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47560#issuecomment-425734905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47560&attempt_id=bbc45c16-c74d-4420-b8a5-d04e6011e9ee)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b5kg9wngkxsi4lygrjpx0qd9jknm688z-kubernetes-1.12.0-man
checking for references to /build in /nix/store/b5kg9wngkxsi4lygrjpx0qd9jknm688z-kubernetes-1.12.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/svia3ykis7bpbkb0rqvl6hrlwhjkmvrk-kubernetes-1.12.0-pause
shrinking /nix/store/svia3ykis7bpbkb0rqvl6hrlwhjkmvrk-kubernetes-1.12.0-pause/bin/pause
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/svia3ykis7bpbkb0rqvl6hrlwhjkmvrk-kubernetes-1.12.0-pause/bin
patching script interpreter paths in /nix/store/svia3ykis7bpbkb0rqvl6hrlwhjkmvrk-kubernetes-1.12.0-pause
checking for references to /build in /nix/store/svia3ykis7bpbkb0rqvl6hrlwhjkmvrk-kubernetes-1.12.0-pause...
/nix/store/wlf9kh08c3w07lb6wc7wnymazdllyzxd-kubernetes-1.12.0
```
