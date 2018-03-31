From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.02.26.00 -> 2018.03.26.00
Date: Sat, 31 Mar 2018 18:01:37 +0000
Message-ID: <38240.c377711678@nixpkgs.nixlore.dev>
In-Reply-To: <38240@nixpkgs.nixlore.dev>
References: <38240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38240#issuecomment-377711678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38240&attempt_id=3b516442-2107-40a1-80de-dd7a2091add4)

Attempted: folly

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00
shrinking /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00/lib/libfolly.so.57.0.0
shrinking /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00/lib/libfollyinit.so.57.0.0
shrinking /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00/lib/libfollylogging.so.57.0.0
shrinking /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00/lib/libfollybenchmark.so.57.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00/lib
patching script interpreter paths in /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00
checking for references to /tmp/nix-build-folly-2018.03.26.00.drv-0 in /nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00...
/nix/store/3gv71wva8lpjgwvi5rrdq4441xk112w7-folly-2018.03.26.00
```
