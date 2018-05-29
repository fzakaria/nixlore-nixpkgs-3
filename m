From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eid-mw: 4.1.9 -> 4.4.1
Date: Tue, 29 May 2018 11:40:13 +0000
Message-ID: <40237.c392746256@nixpkgs.nixlore.dev>
In-Reply-To: <40237@nixpkgs.nixlore.dev>
References: <40237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40237#issuecomment-392746256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40237&attempt_id=be2320b1-2c34-4436-967f-3e8c3a97b3d4)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/libexec/beid-changepin
shrinking /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/libexec/beid-askpin
shrinking /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/lib/libeidviewer.so.0.1.0
shrinking /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/lib/libbeidpkcs11.so.0.0.0
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/lib  /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/libexec  /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/bin
patching script interpreter paths in /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1
/nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/1gk1g42x90yp3avlz3grxv917ppvqf5s-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1...
/nix/store/9bp52x9lg5gqp0147ci913q2dawf4dmf-eid-mw-4.4.1
```
