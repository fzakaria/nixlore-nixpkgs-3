From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pspg: 1.2.1 -> 1.3.0
Date: Thu, 16 Aug 2018 22:01:17 +0000
Message-ID: <45160.c413697925@nixpkgs.nixlore.dev>
In-Reply-To: <45160@nixpkgs.nixlore.dev>
References: <45160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45160#issuecomment-413697925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45160&attempt_id=d012cc84-973a-431b-bd4d-455222867640)

Attempted: pspg

Partial log (click to expand)
```
install flags: SHELL=/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash PREFIX=/nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0 PKG_CONFIG=/nix/store/5rqmfm3l520mzklmq84k5350jiziix60-pkg-config-0.29.2/bin/pkg-config install
tools/install.sh bin pspg "/nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0/bin"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0
shrinking /nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0/bin/pspg
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0/bin
patching script interpreter paths in /nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0
checking for references to /build in /nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0...
/nix/store/2nc66dksx78wgzya29yi82xkfj9mzxvn-pspg-1.3.0
```
