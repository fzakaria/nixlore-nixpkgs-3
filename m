From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nq: 0.2.2 -> 0.3.1
Date: Sat, 17 Mar 2018 09:03:17 +0000
Message-ID: <37234.c373905491@nixpkgs.nixlore.dev>
In-Reply-To: <37234@nixpkgs.nixlore.dev>
References: <37234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37234#issuecomment-373905491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37234&attempt_id=cea90a52-a5d2-4934-a03f-aff6b5080a98)

Attempted: nq

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1
shrinking /nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1/bin/fq
shrinking /nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1/bin/nq
gzipping man pages under /nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1/bin 
patching script interpreter paths in /nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1
/nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1/bin/tq: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-nq-0.3.1.drv-0 in /nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1...
/nix/store/gyphh3yyw7k1m0igds051f5rnkap5j8q-nq-0.3.1
```
