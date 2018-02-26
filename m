From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entr: 3.9 -> 4.0
Date: Mon, 26 Feb 2018 04:52:20 +0000
Message-ID: <35631.c368389713@nixpkgs.nixlore.dev>
In-Reply-To: <35631@nixpkgs.nixlore.dev>
References: <35631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35631#issuecomment-368389713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35631&attempt_id=a2488f83-84e2-4abc-bb7c-ba024e776580)

Partial log (click to expand)
```
installing
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash PREFIX=\$\(out\)
install entr /nix/store/ngghbbnd7q6kmnjab8rl3zxd1v0x7g3a-entr-4.0/bin
install -m 644 entr.1 /nix/store/ngghbbnd7q6kmnjab8rl3zxd1v0x7g3a-entr-4.0/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/ngghbbnd7q6kmnjab8rl3zxd1v0x7g3a-entr-4.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngghbbnd7q6kmnjab8rl3zxd1v0x7g3a-entr-4.0/bin
patching script interpreter paths in /nix/store/ngghbbnd7q6kmnjab8rl3zxd1v0x7g3a-entr-4.0
/nix/store/ngghbbnd7q6kmnjab8rl3zxd1v0x7g3a-entr-4.0
```
