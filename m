From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rankwidth: init at 0.7
Date: Mon, 23 Apr 2018 22:59:56 +0000
Message-ID: <38802.c383749230@nixpkgs.nixlore.dev>
In-Reply-To: <38802@nixpkgs.nixlore.dev>
References: <38802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38802#issuecomment-383749230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38802&attempt_id=a75d3cff-5099-4a0e-9ad4-0e956f17ed34)

Attempted: rankwidth

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 rw.h '/nix/store/25dg8if1dl2rh2w74sx9g7327pa34a2n-rankwidth-0.7/include'
make[1]: Leaving directory '/build/rw-0.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/25dg8if1dl2rh2w74sx9g7327pa34a2n-rankwidth-0.7
shrinking /nix/store/25dg8if1dl2rh2w74sx9g7327pa34a2n-rankwidth-0.7/lib/librw.so.0.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/25dg8if1dl2rh2w74sx9g7327pa34a2n-rankwidth-0.7/lib
patching script interpreter paths in /nix/store/25dg8if1dl2rh2w74sx9g7327pa34a2n-rankwidth-0.7
checking for references to /build in /nix/store/25dg8if1dl2rh2w74sx9g7327pa34a2n-rankwidth-0.7...
/nix/store/25dg8if1dl2rh2w74sx9g7327pa34a2n-rankwidth-0.7
```
