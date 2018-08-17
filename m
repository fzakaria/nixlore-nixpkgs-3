From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.34 -> 0.6.35
Date: Fri, 17 Aug 2018 07:14:18 +0000
Message-ID: <45203.c413779114@nixpkgs.nixlore.dev>
In-Reply-To: <45203@nixpkgs.nixlore.dev>
References: <45203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45203#issuecomment-413779114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45203&attempt_id=dcbb9e5b-f30c-4e25-a74a-00329750f9d3)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/bin/mergesolv
shrinking /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/lib64/libsolvext.so.0
shrinking /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/lib64/libsolv.so.0
gzipping man pages under /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/lib64  /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/bin
patching script interpreter paths in /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35
checking for references to /build in /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35...
moving /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/lib64/* to /nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35/lib
/nix/store/l9524lwvlws3kv28xzzsa46f3n05sr0r-libsolv-0.6.35
```
