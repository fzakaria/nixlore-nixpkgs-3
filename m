From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.22 -> 1.8.23
Date: Wed, 02 May 2018 16:34:45 +0000
Message-ID: <39865.c386040424@nixpkgs.nixlore.dev>
In-Reply-To: <39865@nixpkgs.nixlore.dev>
References: <39865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39865#issuecomment-386040424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39865&attempt_id=1d0bae04-67d2-4463-94b0-a40a879df601)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/libexec/sudo/sudoers.so
shrinking /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/libexec/sudo/group_file.so
shrinking /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/libexec/sudo/libsudo_util.so.0.0.0
gzipping man pages under /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/libexec  /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/bin  /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/sbin
patching script interpreter paths in /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23
checking for references to /build in /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23...
moving /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/sbin/* to /nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23/bin
/nix/store/r855q010yjifkpw2fkbfv40jsjxbxdp8-sudo-1.8.23
```
