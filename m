From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmark: init at 1.3.6
Date: Sun, 18 Mar 2018 11:46:31 +0000
Message-ID: <37211.c373991852@nixpkgs.nixlore.dev>
In-Reply-To: <37211@nixpkgs.nixlore.dev>
References: <37211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37211#issuecomment-373991852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37211&attempt_id=fb9c7f46-3b5e-40d2-9614-3e9fc25f344d)

Attempted: mmark

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/aarkfxlqw6v0xzy8wmj767z84lg4ybd6-mmark-1.3.6-bin/bin
patching script interpreter paths in /nix/store/aarkfxlqw6v0xzy8wmj767z84lg4ybd6-mmark-1.3.6-bin
checking for references to /build in /nix/store/aarkfxlqw6v0xzy8wmj767z84lg4ybd6-mmark-1.3.6-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/1hbxl8c617kwy6f3104azbqa30507gpz-mmark-1.3.6
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/1hbxl8c617kwy6f3104azbqa30507gpz-mmark-1.3.6
/nix/store/1hbxl8c617kwy6f3104azbqa30507gpz-mmark-1.3.6/share/go/src/github.com/miekg/mmark/.rel.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/1hbxl8c617kwy6f3104azbqa30507gpz-mmark-1.3.6...
/nix/store/aarkfxlqw6v0xzy8wmj767z84lg4ybd6-mmark-1.3.6-bin
```
