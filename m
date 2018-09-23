From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcardiacarrest: 12.1-6 -> 12.1-7
Date: Sun, 23 Sep 2018 18:12:29 +0000
Message-ID: <47235.c423835915@nixpkgs.nixlore.dev>
In-Reply-To: <47235@nixpkgs.nixlore.dev>
References: <47235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47235#issuecomment-423835915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47235&attempt_id=3fafb0e4-e18c-4bf6-8d90-2131a140a30d)

Attempted: libcardiacarrest

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/88xfbrx8vp049r8526m3d7rgk8gs7jsr-libcardiacarrest-12.1-7/lib
patching script interpreter paths in /nix/store/88xfbrx8vp049r8526m3d7rgk8gs7jsr-libcardiacarrest-12.1-7
checking for references to /build in /nix/store/88xfbrx8vp049r8526m3d7rgk8gs7jsr-libcardiacarrest-12.1-7...
shrinking RPATHs of ELF executables and libraries in /nix/store/kym1p5kzsyqr8szlldmwrc8r78b8nqz6-libcardiacarrest-12.1-7-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kym1p5kzsyqr8szlldmwrc8r78b8nqz6-libcardiacarrest-12.1-7-dev/lib
patching script interpreter paths in /nix/store/kym1p5kzsyqr8szlldmwrc8r78b8nqz6-libcardiacarrest-12.1-7-dev
checking for references to /build in /nix/store/kym1p5kzsyqr8szlldmwrc8r78b8nqz6-libcardiacarrest-12.1-7-dev...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
/nix/store/88xfbrx8vp049r8526m3d7rgk8gs7jsr-libcardiacarrest-12.1-7
```
