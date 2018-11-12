From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Mon, 12 Nov 2018 10:16:59 +0000
Message-ID: <50246.c437826992@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#issuecomment-437826992
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50246&attempt_id=99778985-cc0c-4ba6-9954-a3d02d171f1b)

Attempted: libredirect

Partial log (click to expand)
```
'libredirect.so' -> '/nix/store/y0qqg5bv77lwzjz6cn14x0wpiv6lh8pm-libredirect-0/lib/libredirect.so'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y0qqg5bv77lwzjz6cn14x0wpiv6lh8pm-libredirect-0
shrinking /nix/store/y0qqg5bv77lwzjz6cn14x0wpiv6lh8pm-libredirect-0/lib/libredirect.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y0qqg5bv77lwzjz6cn14x0wpiv6lh8pm-libredirect-0/lib
patching script interpreter paths in /nix/store/y0qqg5bv77lwzjz6cn14x0wpiv6lh8pm-libredirect-0
checking for references to /build in /nix/store/y0qqg5bv77lwzjz6cn14x0wpiv6lh8pm-libredirect-0...
running install tests
/nix/store/y0qqg5bv77lwzjz6cn14x0wpiv6lh8pm-libredirect-0
```
