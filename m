From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 1.5.0 -> 1.5.2
Date: Tue, 27 Mar 2018 22:11:04 +0000
Message-ID: <37943.c376692710@nixpkgs.nixlore.dev>
In-Reply-To: <37943@nixpkgs.nixlore.dev>
References: <37943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37943#issuecomment-376692710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37943&attempt_id=2b6651cb-3ad4-4b09-be31-be4f58bf1bd7)

Attempted: linuxPackages.ena

Partial log (click to expand)
```
  LD [M]  /build/source/kernel/linux/ena/ena.ko
make[1]: Leaving directory '/nix/store/9qysyw54mi09b17dz12wy7b08fxhyr3w-linux-4.14.30-dev/lib/modules/4.14.30/build'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b5lhj3qshxv66i1mb18vl9ynyzn0afx8-ena-1.5.2-4.14.30
strip is hashed (/nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip)
stripping (with command strip and flags -S) in /nix/store/b5lhj3qshxv66i1mb18vl9ynyzn0afx8-ena-1.5.2-4.14.30/lib
patching script interpreter paths in /nix/store/b5lhj3qshxv66i1mb18vl9ynyzn0afx8-ena-1.5.2-4.14.30
checking for references to /build in /nix/store/b5lhj3qshxv66i1mb18vl9ynyzn0afx8-ena-1.5.2-4.14.30...
/nix/store/b5lhj3qshxv66i1mb18vl9ynyzn0afx8-ena-1.5.2-4.14.30
```
