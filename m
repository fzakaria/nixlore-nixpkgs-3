From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm-unstable: init at 2018-03-31
Date: Wed, 14 Nov 2018 11:14:16 +0000
Message-ID: <49770.c438627053@nixpkgs.nixlore.dev>
In-Reply-To: <49770@nixpkgs.nixlore.dev>
References: <49770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49770#issuecomment-438627053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49770&attempt_id=7d07f375-e93d-42ec-880e-97116944cd17)

Attempted: dvtm

Partial log (click to expand)
```
shrinking /nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master/bin/dvtm-editor
shrinking /nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master/bin/dvtm
gzipping man pages under /nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master/bin
patching script interpreter paths in /nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master
/nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master/bin/dvtm-pager: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master/bin/dvtm-status: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master...
/nix/store/xj4aqx08nchgakgqwv6pkfn7azx78dvi-dvtm-master
```
