From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gloox: 1.0.20 -> 1.0.21
Date: Thu, 14 Jun 2018 15:31:29 +0000
Message-ID: <42017.c397337912@nixpkgs.nixlore.dev>
In-Reply-To: <42017@nixpkgs.nixlore.dev>
References: <42017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42017#issuecomment-397337912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42017&attempt_id=a633f399-acab-4bbb-86ec-f295efffcbad)

Attempted: gloox

Partial log (click to expand)
```
make[2]: Leaving directory '/build/gloox-1.0.21'
make[1]: Leaving directory '/build/gloox-1.0.21'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rg6j9bzijkaszmpx52svk4bvykyykg3q-gloox-1.0.21
shrinking /nix/store/rg6j9bzijkaszmpx52svk4bvykyykg3q-gloox-1.0.21/lib/libgloox.so.17.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rg6j9bzijkaszmpx52svk4bvykyykg3q-gloox-1.0.21/lib  /nix/store/rg6j9bzijkaszmpx52svk4bvykyykg3q-gloox-1.0.21/bin
patching script interpreter paths in /nix/store/rg6j9bzijkaszmpx52svk4bvykyykg3q-gloox-1.0.21
/nix/store/rg6j9bzijkaszmpx52svk4bvykyykg3q-gloox-1.0.21/bin/gloox-config: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rg6j9bzijkaszmpx52svk4bvykyykg3q-gloox-1.0.21...
```
