From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.4 -> 0.7
Date: Sat, 25 Aug 2018 12:45:27 +0000
Message-ID: <44890.c415966898@nixpkgs.nixlore.dev>
In-Reply-To: <44890@nixpkgs.nixlore.dev>
References: <44890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44890#issuecomment-415966898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44890&attempt_id=5b01c399-9d04-4a99-9e9e-5acd5d3dead9)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7/bin/connect-network'...
shrinking RPATHs of ELF executables and libraries in /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7
shrinking /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7/libexec/iwd
shrinking /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7/bin/iwmon
shrinking /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7/bin/iwctl
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7/lib  /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7/libexec  /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7/bin
patching script interpreter paths in /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7
checking for references to /build in /nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7...
/nix/store/dm9i8f9rbyq2l9g2zv7ngp68mhhf77ps-iwd-0.7
```
