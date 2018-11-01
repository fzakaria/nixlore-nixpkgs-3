From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Thu, 01 Nov 2018 19:27:28 +0000
Message-ID: <49347.c435157437@nixpkgs.nixlore.dev>
In-Reply-To: <49347@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#issuecomment-435157437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49347&attempt_id=0e86433d-aebc-4586-89ba-a60c29a6c996)

Attempted: easysnap

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xxybglx58fzjmbdd8z3xpdyc97zhsw55-easysnap-unstable-2018-10-28
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxybglx58fzjmbdd8z3xpdyc97zhsw55-easysnap-unstable-2018-10-28/bin
patching script interpreter paths in /nix/store/xxybglx58fzjmbdd8z3xpdyc97zhsw55-easysnap-unstable-2018-10-28
/nix/store/xxybglx58fzjmbdd8z3xpdyc97zhsw55-easysnap-unstable-2018-10-28/bin/easysnapRecv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/xxybglx58fzjmbdd8z3xpdyc97zhsw55-easysnap-unstable-2018-10-28/bin/easysnap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xxybglx58fzjmbdd8z3xpdyc97zhsw55-easysnap-unstable-2018-10-28...
/nix/store/xxybglx58fzjmbdd8z3xpdyc97zhsw55-easysnap-unstable-2018-10-28
```
