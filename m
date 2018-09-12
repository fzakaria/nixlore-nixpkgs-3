From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: add $dev output
Date: Wed, 12 Sep 2018 06:59:02 +0000
Message-ID: <46558.c420534663@nixpkgs.nixlore.dev>
In-Reply-To: <46558@nixpkgs.nixlore.dev>
References: <46558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46558#issuecomment-420534663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46558&attempt_id=24011bdd-ab66-41ce-8878-b20800ac931e)

Attempted: iproute

Partial log (click to expand)
```
strip is /nix/store/lw308kxqcm9frx4vlfjh30da1x4gsmwx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6x98r6kvj3z4pavw62c2i0x2wl5y75yz-iproute2-4.18.0/lib  /nix/store/6x98r6kvj3z4pavw62c2i0x2wl5y75yz-iproute2-4.18.0/sbin
patching script interpreter paths in /nix/store/6x98r6kvj3z4pavw62c2i0x2wl5y75yz-iproute2-4.18.0
checking for references to /build in /nix/store/6x98r6kvj3z4pavw62c2i0x2wl5y75yz-iproute2-4.18.0...
moving /nix/store/6x98r6kvj3z4pavw62c2i0x2wl5y75yz-iproute2-4.18.0/sbin/* to /nix/store/6x98r6kvj3z4pavw62c2i0x2wl5y75yz-iproute2-4.18.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/nakhqhb66bhrc5j1b5bql416byrd30w9-iproute2-4.18.0-dev
strip is /nix/store/lw308kxqcm9frx4vlfjh30da1x4gsmwx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nakhqhb66bhrc5j1b5bql416byrd30w9-iproute2-4.18.0-dev
checking for references to /build in /nix/store/nakhqhb66bhrc5j1b5bql416byrd30w9-iproute2-4.18.0-dev...
/nix/store/6x98r6kvj3z4pavw62c2i0x2wl5y75yz-iproute2-4.18.0
```
