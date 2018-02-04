From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grobi: init at 0.3.0
Date: Sun, 04 Feb 2018 08:04:37 +0000
Message-ID: <34567.c362888644@nixpkgs.nixlore.dev>
In-Reply-To: <34567@nixpkgs.nixlore.dev>
References: <34567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34567#issuecomment-362888644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34567&attempt_id=1ade646d-9cc3-494b-a63c-83d3f5c1d144)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mg1jxsgycvbvs8b5mz18l8rjy41bkydb-grobi-0.3.0-bin/bin
patching script interpreter paths in /nix/store/mg1jxsgycvbvs8b5mz18l8rjy41bkydb-grobi-0.3.0-bin
checking for references to /build in /nix/store/mg1jxsgycvbvs8b5mz18l8rjy41bkydb-grobi-0.3.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/yv2wnnklqgkrczwzf6ifxlf82g8kw5rv-grobi-0.3.0
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/yv2wnnklqgkrczwzf6ifxlf82g8kw5rv-grobi-0.3.0
/nix/store/yv2wnnklqgkrczwzf6ifxlf82g8kw5rv-grobi-0.3.0/share/go/src/github.com/fd0/grobi/vendor/github.com/jessevdk/go-flags/check_crosscompile.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/yv2wnnklqgkrczwzf6ifxlf82g8kw5rv-grobi-0.3.0...
/nix/store/mg1jxsgycvbvs8b5mz18l8rjy41bkydb-grobi-0.3.0-bin
```
