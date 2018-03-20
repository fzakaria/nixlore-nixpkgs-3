From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdparm: 9.54 -> 9.55
Date: Tue, 20 Mar 2018 12:42:48 +0000
Message-ID: <37441.c374583536@nixpkgs.nixlore.dev>
In-Reply-To: <37441@nixpkgs.nixlore.dev>
References: <37441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37441#issuecomment-374583536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37441&attempt_id=3384a32a-cc7e-4d9c-a143-9fca496621bd)

Attempted: hdparm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55
shrinking /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55/sbin/hdparm
gzipping man pages under /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55/sbin
patching script interpreter paths in /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55
checking for references to /build in /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55...
moving /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55/sbin/* to /nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55/bin
/nix/store/3v1d4dqb8mi24ww3s5rk7zvj9a23589i-hdparm-9.55
```
