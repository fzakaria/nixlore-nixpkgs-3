From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caprice32 : init at unstable-2018-02-10
Date: Fri, 16 Feb 2018 19:20:13 +0000
Message-ID: <35008.c366333018@nixpkgs.nixlore.dev>
In-Reply-To: <35008@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008#issuecomment-366333018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35008&attempt_id=d807d917-3388-4c4e-92bc-94b6f6f2d2bc)

Partial log (click to expand)
```
cp -r resources rom /nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695//share/caprice32
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695
shrinking /nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695/bin/cap32
gzipping man pages under /nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695/bin
patching script interpreter paths in /nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695
checking for references to /build in /nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695...
/nix/store/qpinmdv5ih2vac0bp4hl9ic0lhkba2bb-caprice32-20180210-53de695
```
