From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Mon, 26 Feb 2018 05:41:07 +0000
Message-ID: <35622.c368395863@nixpkgs.nixlore.dev>
In-Reply-To: <35622@nixpkgs.nixlore.dev>
References: <35622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35622#issuecomment-368395863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35622&attempt_id=5680e462-aad4-490b-87d5-c98f124b2ed9)

Partial log (click to expand)
```
shrinking /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/lib/dhcpcd/dev/udev.so
shrinking /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/sbin/dhcpcd
gzipping man pages under /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/lib  /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/libexec  /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/sbin
patching script interpreter paths in /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1
/nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/libexec/dhcpcd-run-hooks: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1...
moving /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/sbin/* to /nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1/bin
/nix/store/l5hjvl40psk1xxiaf0bnnhv75sl65j7f-dhcpcd-7.0.1
```
