From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: 52.7.4 -> 52.8.0
Date: Thu, 17 May 2018 08:39:29 +0000
Message-ID: <40644.c389790637@nixpkgs.nixlore.dev>
In-Reply-To: <40644@nixpkgs.nixlore.dev>
References: <40644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40644#issuecomment-389790637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40644&attempt_id=829270c4-f455-4e10-af92-1498395b44eb)

Attempted: spidermonkey_52

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0
shrinking /nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0/bin/js52
shrinking /nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0/lib/libmozjs-52.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0/lib  /nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0/bin
patching script interpreter paths in /nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0
/nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0/bin/js52-config: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0...
/nix/store/3gss3mh2spqr813kh9r7dc55n8f9kw5r-spidermonkey-52.8.0
```
