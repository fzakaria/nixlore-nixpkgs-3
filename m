From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] detox: fix missing safe.tbl
Date: Fri, 08 Jun 2018 10:50:58 +0000
Message-ID: <41671.c395725092@nixpkgs.nixlore.dev>
In-Reply-To: <41671@nixpkgs.nixlore.dev>
References: <41671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41671#issuecomment-395725092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41671&attempt_id=3b7bb7e5-6c6f-43e4-ac33-b6ef30819c90)

Attempted: detox

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0
shrinking /nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0/bin/inline-detox
shrinking /nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0/bin/detox
gzipping man pages under /nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0/bin
patching script interpreter paths in /nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0
checking for references to /build in /nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0...
/nix/store/i8nkcpcxcjjfkk8khqwi4br32qnayzcy-detox-1.2.0
```
