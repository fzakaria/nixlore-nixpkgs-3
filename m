From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easysnap: init at 2018-10-28
Date: Mon, 29 Oct 2018 19:20:29 +0000
Message-ID: <49347.c434044551@nixpkgs.nixlore.dev>
In-Reply-To: <49347@nixpkgs.nixlore.dev>
References: <49347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49347#issuecomment-434044551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49347&attempt_id=f97ec7c7-6c46-4f62-a8ce-6a207e3a8693)

Attempted: easysnap

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q47jb2mlfv2ncfw4lwwahlbahyssnibh-easysnap-unstable-2018-10-28
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q47jb2mlfv2ncfw4lwwahlbahyssnibh-easysnap-unstable-2018-10-28/bin
patching script interpreter paths in /nix/store/q47jb2mlfv2ncfw4lwwahlbahyssnibh-easysnap-unstable-2018-10-28
/nix/store/q47jb2mlfv2ncfw4lwwahlbahyssnibh-easysnap-unstable-2018-10-28/bin/easysnapRecv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/q47jb2mlfv2ncfw4lwwahlbahyssnibh-easysnap-unstable-2018-10-28/bin/easysnap: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/q47jb2mlfv2ncfw4lwwahlbahyssnibh-easysnap-unstable-2018-10-28...
/nix/store/q47jb2mlfv2ncfw4lwwahlbahyssnibh-easysnap-unstable-2018-10-28
```
