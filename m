From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: init at 3.0.0b3
Date: Tue, 04 Sep 2018 04:08:29 +0000
Message-ID: <45632.c418235460@nixpkgs.nixlore.dev>
In-Reply-To: <45632@nixpkgs.nixlore.dev>
References: <45632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45632#issuecomment-418235460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45632&attempt_id=3e06ed6d-dd43-4128-8faf-061649f4f66d)

Attempted: thonny

Partial log (click to expand)
```
Installing collected packages: thonny
Successfully installed thonny-3.0.0b3
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2l2v27bcq4f9a0h0sffnwkxl8facdd0g-thonny-3.0.0b3
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l2v27bcq4f9a0h0sffnwkxl8facdd0g-thonny-3.0.0b3/lib  /nix/store/2l2v27bcq4f9a0h0sffnwkxl8facdd0g-thonny-3.0.0b3/bin
patching script interpreter paths in /nix/store/2l2v27bcq4f9a0h0sffnwkxl8facdd0g-thonny-3.0.0b3
checking for references to /build in /nix/store/2l2v27bcq4f9a0h0sffnwkxl8facdd0g-thonny-3.0.0b3...
wrapping `/nix/store/2l2v27bcq4f9a0h0sffnwkxl8facdd0g-thonny-3.0.0b3/bin/.thonny-wrapped'...
```
