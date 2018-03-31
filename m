From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.18 -> 4.19
Date: Sat, 31 Mar 2018 09:55:13 +0000
Message-ID: <38199.c377681338@nixpkgs.nixlore.dev>
In-Reply-To: <38199@nixpkgs.nixlore.dev>
References: <38199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38199#issuecomment-377681338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38199&attempt_id=2e6dd16e-0448-4ffd-817a-ab0740965101)

Attempted: nspr

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/62qhw1kygskw4cic8kay7pfr4jnfyhxn-nspr-4.19/lib
patching script interpreter paths in /nix/store/62qhw1kygskw4cic8kay7pfr4jnfyhxn-nspr-4.19
checking for references to /build in /nix/store/62qhw1kygskw4cic8kay7pfr4jnfyhxn-nspr-4.19...
shrinking RPATHs of ELF executables and libraries in /nix/store/0s7d10x9w403ip25qspsin8ajd8fk282-nspr-4.19-dev
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0s7d10x9w403ip25qspsin8ajd8fk282-nspr-4.19-dev/lib  /nix/store/0s7d10x9w403ip25qspsin8ajd8fk282-nspr-4.19-dev/bin
patching script interpreter paths in /nix/store/0s7d10x9w403ip25qspsin8ajd8fk282-nspr-4.19-dev
/nix/store/0s7d10x9w403ip25qspsin8ajd8fk282-nspr-4.19-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/0s7d10x9w403ip25qspsin8ajd8fk282-nspr-4.19-dev...
/nix/store/62qhw1kygskw4cic8kay7pfr4jnfyhxn-nspr-4.19
```
