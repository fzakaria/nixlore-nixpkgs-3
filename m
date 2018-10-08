From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/triggerhappy: add module for triggerhappy hotkey daemon
Date: Mon, 08 Oct 2018 18:56:55 +0000
Message-ID: <45109.c427943389@nixpkgs.nixlore.dev>
In-Reply-To: <45109@nixpkgs.nixlore.dev>
References: <45109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45109#issuecomment-427943389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45109&attempt_id=8dbee781-f30d-4bb5-99c5-0be03d04092f)

Attempted: triggerhappy

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0
shrinking /nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0/bin/th-cmd
shrinking /nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0/bin/thd
gzipping man pages under /nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0/bin
patching script interpreter paths in /nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0
checking for references to /build in /nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0...
/nix/store/hqxap8x9y8mn54x6i7rs4m2xpl0rdnh5-triggerhappy-0.5.0
```
