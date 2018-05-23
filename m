From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 09:36:40 +0000
Message-ID: <40967.c391285326@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391285326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=c21d2f4a-a63d-410a-b926-fe923b40e2f9)

Attempted: openssh

Partial log (click to expand)
```
shrinking /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1/libexec/ssh-keysign
shrinking /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1/libexec/ssh-pkcs11-helper
shrinking /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1/libexec/sftp-server
gzipping man pages under /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1/libexec  /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1/bin
patching script interpreter paths in /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1
/nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1...
/nix/store/mq0606wmbb3fczm7ic2dfnigwa0w3zam-openssh-7.7p1
```
