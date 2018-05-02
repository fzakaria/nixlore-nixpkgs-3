From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.20 -> 0.4.23
Date: Wed, 02 May 2018 10:12:04 +0000
Message-ID: <39852.c385929925@nixpkgs.nixlore.dev>
In-Reply-To: <39852@nixpkgs.nixlore.dev>
References: <39852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39852#issuecomment-385929925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39852&attempt_id=6b315911-1e32-4b2e-95e1-297e9054f919)

Attempted: solc

Partial log (click to expand)
```
shrinking /nix/store/0c1b47q8vksky8amwvad4n90jj5p79yh-solc-0.4.23/lib/libdevcore.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0c1b47q8vksky8amwvad4n90jj5p79yh-solc-0.4.23/lib  /nix/store/0c1b47q8vksky8amwvad4n90jj5p79yh-solc-0.4.23/bin
patching script interpreter paths in /nix/store/0c1b47q8vksky8amwvad4n90jj5p79yh-solc-0.4.23
checking for references to /build in /nix/store/0c1b47q8vksky8amwvad4n90jj5p79yh-solc-0.4.23...
shrinking RPATHs of ELF executables and libraries in /nix/store/8n7y2gyig2x51dcbi7z3y10hpn3q0i2z-solc-0.4.23-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8n7y2gyig2x51dcbi7z3y10hpn3q0i2z-solc-0.4.23-dev
checking for references to /build in /nix/store/8n7y2gyig2x51dcbi7z3y10hpn3q0i2z-solc-0.4.23-dev...
/nix/store/0c1b47q8vksky8amwvad4n90jj5p79yh-solc-0.4.23
```
