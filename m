From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastpass-cli: 1.2.2 -> 1.3.0
Date: Tue, 20 Mar 2018 17:30:55 +0000
Message-ID: <37466.c374687072@nixpkgs.nixlore.dev>
In-Reply-To: <37466@nixpkgs.nixlore.dev>
References: <37466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37466#issuecomment-374687072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37466&attempt_id=845ab4da-be93-449e-9c07-359c7f9004a7)

Attempted: lastpass-cli

Partial log (click to expand)
```
[100%] Built target install-doc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kdc1lz802jc77aw8r7km7bky8x0f7kas-lastpass-cli-1.3.0
shrinking /nix/store/kdc1lz802jc77aw8r7km7bky8x0f7kas-lastpass-cli-1.3.0/bin/lpass
gzipping man pages under /nix/store/kdc1lz802jc77aw8r7km7bky8x0f7kas-lastpass-cli-1.3.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdc1lz802jc77aw8r7km7bky8x0f7kas-lastpass-cli-1.3.0/bin
patching script interpreter paths in /nix/store/kdc1lz802jc77aw8r7km7bky8x0f7kas-lastpass-cli-1.3.0
checking for references to /build in /nix/store/kdc1lz802jc77aw8r7km7bky8x0f7kas-lastpass-cli-1.3.0...
/nix/store/kdc1lz802jc77aw8r7km7bky8x0f7kas-lastpass-cli-1.3.0
```
