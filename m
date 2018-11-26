From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: install completions
Date: Mon, 26 Nov 2018 21:35:04 +0000
Message-ID: <51083.c441807348@nixpkgs.nixlore.dev>
In-Reply-To: <51083@nixpkgs.nixlore.dev>
References: <51083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51083#issuecomment-441807348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51083&attempt_id=98c64aa0-8a13-4071-b56a-1a05cb4a3580)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zpzbqsz9y7fx7f44xmhkg58xj5q58dls-kubetail-1.6.5
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpzbqsz9y7fx7f44xmhkg58xj5q58dls-kubetail-1.6.5/bin
patching script interpreter paths in /nix/store/zpzbqsz9y7fx7f44xmhkg58xj5q58dls-kubetail-1.6.5
/nix/store/zpzbqsz9y7fx7f44xmhkg58xj5q58dls-kubetail-1.6.5/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/zpzbqsz9y7fx7f44xmhkg58xj5q58dls-kubetail-1.6.5...
/nix/store/zpzbqsz9y7fx7f44xmhkg58xj5q58dls-kubetail-1.6.5
```
