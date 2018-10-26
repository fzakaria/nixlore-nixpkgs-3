From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: init at 2018-10-20
Date: Fri, 26 Oct 2018 18:04:37 +0000
Message-ID: <49052.c433494866@nixpkgs.nixlore.dev>
In-Reply-To: <49052@nixpkgs.nixlore.dev>
References: <49052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49052#issuecomment-433494866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49052&attempt_id=4a6abc17-08b7-4b5d-a65c-f60f9ec42ae1)

Attempted: dmrconfig

Partial log (click to expand)
```
install flags: SHELL=/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash install
install -c -s dmrconfig /nix/store/s6f8xlhnwk12x9zzfsmawpqnqjjvyvpy-dmrconfig-2018-10-20/bin/dmrconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s6f8xlhnwk12x9zzfsmawpqnqjjvyvpy-dmrconfig-2018-10-20
shrinking /nix/store/s6f8xlhnwk12x9zzfsmawpqnqjjvyvpy-dmrconfig-2018-10-20/bin/dmrconfig
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6f8xlhnwk12x9zzfsmawpqnqjjvyvpy-dmrconfig-2018-10-20/bin
patching script interpreter paths in /nix/store/s6f8xlhnwk12x9zzfsmawpqnqjjvyvpy-dmrconfig-2018-10-20
checking for references to /build in /nix/store/s6f8xlhnwk12x9zzfsmawpqnqjjvyvpy-dmrconfig-2018-10-20...
/nix/store/s6f8xlhnwk12x9zzfsmawpqnqjjvyvpy-dmrconfig-2018-10-20
```
