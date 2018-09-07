From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.13 -> 0.23.14
Date: Fri, 07 Sep 2018 10:04:55 +0000
Message-ID: <46220.c419390667@nixpkgs.nixlore.dev>
In-Reply-To: <46220@nixpkgs.nixlore.dev>
References: <46220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46220#issuecomment-419390667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46220&attempt_id=68c3d542-d1b4-4121-b034-e6c809112b4f)

Attempted: p11-kit

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/r6jfm4j9xdbzclmqvxp4b5yg1kv6dq5q-p11-kit-0.23.14
checking for references to /build in /nix/store/r6jfm4j9xdbzclmqvxp4b5yg1kv6dq5q-p11-kit-0.23.14...
shrinking RPATHs of ELF executables and libraries in /nix/store/wrm1r618x6f74gn7ff25mzkg9d06jhkc-p11-kit-0.23.14-dev
shrinking /nix/store/wrm1r618x6f74gn7ff25mzkg9d06jhkc-p11-kit-0.23.14-dev/bin/trust
shrinking /nix/store/wrm1r618x6f74gn7ff25mzkg9d06jhkc-p11-kit-0.23.14-dev/bin/p11-kit
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wrm1r618x6f74gn7ff25mzkg9d06jhkc-p11-kit-0.23.14-dev/lib  /nix/store/wrm1r618x6f74gn7ff25mzkg9d06jhkc-p11-kit-0.23.14-dev/bin
patching script interpreter paths in /nix/store/wrm1r618x6f74gn7ff25mzkg9d06jhkc-p11-kit-0.23.14-dev
checking for references to /build in /nix/store/wrm1r618x6f74gn7ff25mzkg9d06jhkc-p11-kit-0.23.14-dev...
/nix/store/r6jfm4j9xdbzclmqvxp4b5yg1kv6dq5q-p11-kit-0.23.14
```
