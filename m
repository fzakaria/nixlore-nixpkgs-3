From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sedutil: init at 1.15.1 and corresponding nixos module
Date: Wed, 16 May 2018 04:35:25 +0000
Message-ID: <40581.c389391700@nixpkgs.nixlore.dev>
In-Reply-To: <40581@nixpkgs.nixlore.dev>
References: <40581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40581#issuecomment-389391700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40581&attempt_id=60281c3b-fde4-4454-8d19-7b9027775e0a)

Attempted: sedutil

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1
shrinking /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1/sbin/linuxpba
shrinking /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1/sbin/sedutil-cli
gzipping man pages under /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1/sbin
patching script interpreter paths in /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1
checking for references to /build in /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1...
moving /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1/sbin/* to /nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1/bin
/nix/store/pz56afl3z81jgn5v6a0dzd00cx9lmjlz-sedutil-1.15.1
```
