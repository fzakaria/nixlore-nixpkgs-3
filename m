From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: 1.6.1 -> 1.6.4
Date: Fri, 28 Sep 2018 22:48:27 +0000
Message-ID: <47502.c425587168@nixpkgs.nixlore.dev>
In-Reply-To: <47502@nixpkgs.nixlore.dev>
References: <47502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47502#issuecomment-425587168
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47502&attempt_id=f3783ab1-6d01-43b4-a7b1-0be492b999a5)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bapx145iyvffj2g1jqqjgb8ywmkph70s-kubetail-1.6.4
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bapx145iyvffj2g1jqqjgb8ywmkph70s-kubetail-1.6.4/bin
patching script interpreter paths in /nix/store/bapx145iyvffj2g1jqqjgb8ywmkph70s-kubetail-1.6.4
/nix/store/bapx145iyvffj2g1jqqjgb8ywmkph70s-kubetail-1.6.4/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bapx145iyvffj2g1jqqjgb8ywmkph70s-kubetail-1.6.4...
/nix/store/bapx145iyvffj2g1jqqjgb8ywmkph70s-kubetail-1.6.4
```
