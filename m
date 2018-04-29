From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Sun, 29 Apr 2018 21:05:13 +0000
Message-ID: <39506.c385281639@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-385281639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39506&attempt_id=3c28758e-6202-497c-b7ca-6a8d0c4d11d7)

Attempted: strongswan

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/lib  /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/libexec  /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/bin  /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/sbin
patching script interpreter paths in /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2
/nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2...
moving /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/sbin/* to /nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2/bin
/nix/store/h5n2a3dby9alljia54w9k0m74wd568lj-strongswan-5.6.2
```
