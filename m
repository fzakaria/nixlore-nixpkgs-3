From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: add support for Python bindings
Date: Wed, 17 Oct 2018 05:51:44 +0000
Message-ID: <48603.c430498415@nixpkgs.nixlore.dev>
In-Reply-To: <48603@nixpkgs.nixlore.dev>
References: <48603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48603#issuecomment-430498415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48603&attempt_id=d6387cb7-c6d4-449e-a94e-847bb057d5c0)

Attempted: python3.pkgs.lirc

Partial log (click to expand)
```
shrinking /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/lib/liblirc_driver.so.0.3.0
shrinking /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/lib/liblirc_client.so.0.6.0
shrinking /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/lib/liblirc.so.0.0.0
gzipping man pages under /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/lib  /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/bin  /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/sbin
patching script interpreter paths in /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1
checking for references to /build in /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1...
moving /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/sbin/* to /nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1/bin
/nix/store/652pssndrb45pyccy43bpbfl7nzplz1i-lirc-0.10.1
```
