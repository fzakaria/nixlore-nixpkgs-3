From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc49: backport retpoline support
Date: Thu, 03 May 2018 11:29:01 +0000
Message-ID: <39914.c386264611@nixpkgs.nixlore.dev>
In-Reply-To: <39914@nixpkgs.nixlore.dev>
References: <39914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39914#issuecomment-386264611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39914&attempt_id=349acdbc-e629-46c8-820a-46b7c1065cc0)

Attempted: gcc49

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/62afwq54bh5vx23vfjb1pp1x53fqac6k-gcc-wrapper-4.9.4
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/62afwq54bh5vx23vfjb1pp1x53fqac6k-gcc-wrapper-4.9.4/bin
patching script interpreter paths in /nix/store/62afwq54bh5vx23vfjb1pp1x53fqac6k-gcc-wrapper-4.9.4
checking for references to /build in /nix/store/62afwq54bh5vx23vfjb1pp1x53fqac6k-gcc-wrapper-4.9.4...
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
/nix/store/62afwq54bh5vx23vfjb1pp1x53fqac6k-gcc-wrapper-4.9.4
```
