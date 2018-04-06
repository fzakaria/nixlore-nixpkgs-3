From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Fri, 06 Apr 2018 20:29:39 +0000
Message-ID: <38528.c379368422@nixpkgs.nixlore.dev>
In-Reply-To: <38528@nixpkgs.nixlore.dev>
References: <38528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38528#issuecomment-379368422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38528&attempt_id=c73fbddf-e008-4ba1-9851-5c4c27293bf9)

Attempted: libedit

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxf5qwsn3fmxrj4i9n6b4n7gli9rhp56-libedit-20170329-3.1/lib
patching script interpreter paths in /nix/store/jxf5qwsn3fmxrj4i9n6b4n7gli9rhp56-libedit-20170329-3.1
checking for references to /build in /nix/store/jxf5qwsn3fmxrj4i9n6b4n7gli9rhp56-libedit-20170329-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/k4myn1v8ywi3nh7ynmzi3ndh96rjqbbl-libedit-20170329-3.1-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k4myn1v8ywi3nh7ynmzi3ndh96rjqbbl-libedit-20170329-3.1-dev/lib
patching script interpreter paths in /nix/store/k4myn1v8ywi3nh7ynmzi3ndh96rjqbbl-libedit-20170329-3.1-dev
checking for references to /build in /nix/store/k4myn1v8ywi3nh7ynmzi3ndh96rjqbbl-libedit-20170329-3.1-dev...
/nix/store/jxf5qwsn3fmxrj4i9n6b4n7gli9rhp56-libedit-20170329-3.1
```
