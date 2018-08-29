From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcov: 35 -> 36
Date: Wed, 29 Aug 2018 16:26:42 +0000
Message-ID: <45755.c417016234@nixpkgs.nixlore.dev>
In-Reply-To: <45755@nixpkgs.nixlore.dev>
References: <45755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45755#issuecomment-417016234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45755&attempt_id=7e7908a9-5e36-4094-9072-345614470211)

Attempted: kcov

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36
shrinking /nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36/bin/kcov-system-daemon
shrinking /nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36/bin/kcov
gzipping man pages under /nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36/bin
patching script interpreter paths in /nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36
checking for references to /build in /nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36...
/nix/store/f1v7v4g9dp9wdmv6n40gcd413m44rajj-kcov-36
```
