From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memo: refactoring dependency paths
Date: Sat, 17 Feb 2018 13:02:48 +0000
Message-ID: <34867.c366440151@nixpkgs.nixlore.dev>
In-Reply-To: <34867@nixpkgs.nixlore.dev>
References: <34867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34867#issuecomment-366440151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34867&attempt_id=cbb9eea7-f604-45c7-8d15-841856d30e1c)

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/4vqnmkigc33l5ph0agj7dq5rb9lyb1c0-memo-0.2/share/man/
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vqnmkigc33l5ph0agj7dq5rb9lyb1c0-memo-0.2/bin
patching script interpreter paths in /nix/store/4vqnmkigc33l5ph0agj7dq5rb9lyb1c0-memo-0.2
/nix/store/4vqnmkigc33l5ph0agj7dq5rb9lyb1c0-memo-0.2/bin/memo: interpreter directive changed from "/bin/bash" to "/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash"
/nix/store/4vqnmkigc33l5ph0agj7dq5rb9lyb1c0-memo-0.2
```
