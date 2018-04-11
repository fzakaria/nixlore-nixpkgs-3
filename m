From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build more commands from Apple's system_cmds
Date: Wed, 11 Apr 2018 02:29:10 +0000
Message-ID: <38715.c380306541@nixpkgs.nixlore.dev>
In-Reply-To: <38715@nixpkgs.nixlore.dev>
References: <38715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38715#issuecomment-380306541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38715&attempt_id=1f87eba9-0702-40ee-88f9-2378ff77895d)

Attempted: openbsm, openpam

Partial log (click to expand)
```
shrinking /nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430/lib/pam_permit.so.2.0.0
shrinking /nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430/lib/pam_deny.so.2.0.0
shrinking /nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430/lib/libpam.so.2.0.0
gzipping man pages under /nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430/lib
patching script interpreter paths in /nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430
checking for references to /build in /nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430...
/nix/store/v6glymbyv1ca3lc3ibzbzqrgdw2idx1f-openbsm-1.1
/nix/store/pmvxnr1kk3kajcydphybdmqs83mqad7i-openpam-20170430
```
