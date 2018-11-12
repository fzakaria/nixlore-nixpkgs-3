From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netselect: 0.3 -> 0.4
Date: Mon, 12 Nov 2018 21:18:32 +0000
Message-ID: <50283.c438031969@nixpkgs.nixlore.dev>
In-Reply-To: <50283@nixpkgs.nixlore.dev>
References: <50283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50283#issuecomment-438031969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50283&attempt_id=8fb656b3-7931-4d4d-ab8b-054cff0d950a)

Attempted: netselect

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4
shrinking /nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4/bin/netselect
gzipping man pages under /nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4/bin
patching script interpreter paths in /nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4
/nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4/bin/netselect-apt: interpreter directive changed from "/bin/bash " to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4...
/nix/store/jf07lsjg3jg1rp6kms0wdffjcb3r90ni-netselect-0.4
```
