From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xe: 0.6.1 -> 0.11
Date: Thu, 15 Mar 2018 20:29:33 +0000
Message-ID: <37144.c373512573@nixpkgs.nixlore.dev>
In-Reply-To: <37144@nixpkgs.nixlore.dev>
References: <37144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37144#issuecomment-373512573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37144&attempt_id=3bc07269-16c0-432c-9b42-b718d54bf113)

Attempted: xe

Partial log (click to expand)
```
install -m0644 _xe /nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11/share/zsh/site-functions
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11
shrinking /nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11/bin/xe
gzipping man pages under /nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11/bin
patching script interpreter paths in /nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11
checking for references to /build in /nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11...
/nix/store/lr3ysmfrndd9amfx2n2b7asskmxsnvj2-xe-0.11
```
