From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.6.33 -> 0.6.34
Date: Sat, 31 Mar 2018 11:57:46 +0000
Message-ID: <38209.c377687973@nixpkgs.nixlore.dev>
In-Reply-To: <38209@nixpkgs.nixlore.dev>
References: <38209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38209#issuecomment-377687973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38209&attempt_id=f03e6cd8-4628-4313-a89d-562aab74953c)

Attempted: libsolv

Partial log (click to expand)
```
shrinking /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/bin/updateinfoxml2solv
shrinking /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/bin/deltainfoxml2solv
gzipping man pages under /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/lib64  /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/bin
patching script interpreter paths in /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34
/nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34
/nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/bin/repo2solv.sh: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34...
moving /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/lib64/* to /nix/store/bs3l8vgzajfslygxd6428x9agz7k0sdz-libsolv-0.6.34/lib
```
