From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_original: 8d -> 9c
Date: Tue, 20 Mar 2018 18:30:44 +0000
Message-ID: <37476.c374708554@nixpkgs.nixlore.dev>
In-Reply-To: <37476@nixpkgs.nixlore.dev>
References: <37476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37476#issuecomment-374708554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37476&attempt_id=10365443-d7e3-42cc-a090-fcc7bf38c661)

Attempted: libjpeg_original

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8wr4vj29dljcxc003svwlk6gkjm5da7-libjpeg-9c/lib
patching script interpreter paths in /nix/store/y8wr4vj29dljcxc003svwlk6gkjm5da7-libjpeg-9c
checking for references to /build in /nix/store/y8wr4vj29dljcxc003svwlk6gkjm5da7-libjpeg-9c...
shrinking RPATHs of ELF executables and libraries in /nix/store/2n2825c8vi2cqvsh9897fqvx498hmh7n-libjpeg-9c-man
gzipping man pages under /nix/store/2n2825c8vi2cqvsh9897fqvx498hmh7n-libjpeg-9c-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/2n2825c8vi2cqvsh9897fqvx498hmh7n-libjpeg-9c-man
checking for references to /build in /nix/store/2n2825c8vi2cqvsh9897fqvx498hmh7n-libjpeg-9c-man...
/nix/store/n70ji5rwajvfgld5c6lhbwjywk3wjn3z-libjpeg-9c-bin
```
