From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fribidi: 1.0.4 -> 1.0.5
Date: Thu, 09 Aug 2018 10:49:40 +0000
Message-ID: <44782.c411717456@nixpkgs.nixlore.dev>
In-Reply-To: <44782@nixpkgs.nixlore.dev>
References: <44782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44782#issuecomment-411717456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44782&attempt_id=26cb315e-6e8b-4e4c-9ef7-163462b1748b)

Attempted: fribidi

Partial log (click to expand)
```
strip is /nix/store/4c1sp8g7p4vqi562jzj8wbcp84zxp03l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/677r38cyi0nayhwmp7dfaz14yc35qxhr-fribidi-1.0.5/lib  /nix/store/677r38cyi0nayhwmp7dfaz14yc35qxhr-fribidi-1.0.5/bin
patching script interpreter paths in /nix/store/677r38cyi0nayhwmp7dfaz14yc35qxhr-fribidi-1.0.5
checking for references to /build in /nix/store/677r38cyi0nayhwmp7dfaz14yc35qxhr-fribidi-1.0.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/fh7h19863mnym46cxf6d44qw1iflyc4q-fribidi-1.0.5-devdoc
gzipping man pages under /nix/store/fh7h19863mnym46cxf6d44qw1iflyc4q-fribidi-1.0.5-devdoc/share/man/
strip is /nix/store/4c1sp8g7p4vqi562jzj8wbcp84zxp03l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fh7h19863mnym46cxf6d44qw1iflyc4q-fribidi-1.0.5-devdoc
checking for references to /build in /nix/store/fh7h19863mnym46cxf6d44qw1iflyc4q-fribidi-1.0.5-devdoc...
/nix/store/677r38cyi0nayhwmp7dfaz14yc35qxhr-fribidi-1.0.5
```
