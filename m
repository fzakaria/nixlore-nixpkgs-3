From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.2 -> 1.7.3
Date: Fri, 10 Aug 2018 09:21:08 +0000
Message-ID: <44862.c412027955@nixpkgs.nixlore.dev>
In-Reply-To: <44862@nixpkgs.nixlore.dev>
References: <44862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44862#issuecomment-412027955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44862&attempt_id=49213ee7-faef-4522-bd42-5fbd25cd706f)

Attempted: pass

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3
gzipping man pages under /nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3/lib  /nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3/bin
patching script interpreter paths in /nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3
/nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3/bin/passmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3...
/nix/store/z76mxv53li3brj14vr1c7nw2fiwyyqqp-password-store-1.7.3
```
