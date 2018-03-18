From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.0 -> 9.12.1
Date: Sun, 18 Mar 2018 01:35:20 +0000
Message-ID: <37274.c373965952@nixpkgs.nixlore.dev>
In-Reply-To: <37274@nixpkgs.nixlore.dev>
References: <37274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37274#issuecomment-373965952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37274&attempt_id=43083546-5475-4d0e-99e8-940d423e21ff)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/qwpvk1ii50bnly0i4y11ha7ynjzsz0mz-bind-9.12.1-dnsutils/bin
patching script interpreter paths in /nix/store/qwpvk1ii50bnly0i4y11ha7ynjzsz0mz-bind-9.12.1-dnsutils
checking for references to /build in /nix/store/qwpvk1ii50bnly0i4y11ha7ynjzsz0mz-bind-9.12.1-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/bkhcb60irmjmp8czc1904q4marxzkl0d-bind-9.12.1-host
shrinking /nix/store/bkhcb60irmjmp8czc1904q4marxzkl0d-bind-9.12.1-host/bin/host
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bkhcb60irmjmp8czc1904q4marxzkl0d-bind-9.12.1-host/bin
patching script interpreter paths in /nix/store/bkhcb60irmjmp8czc1904q4marxzkl0d-bind-9.12.1-host
checking for references to /build in /nix/store/bkhcb60irmjmp8czc1904q4marxzkl0d-bind-9.12.1-host...
/nix/store/9i6c9yx3p0gvhphd4ahj8pfcm0n78han-bind-9.12.1
```
