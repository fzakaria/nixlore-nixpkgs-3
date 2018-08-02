From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyproxy: init at 1.8.4
Date: Thu, 02 Aug 2018 14:08:06 +0000
Message-ID: <44342.c409938995@nixpkgs.nixlore.dev>
In-Reply-To: <44342@nixpkgs.nixlore.dev>
References: <44342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44342#issuecomment-409938995
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44342&attempt_id=dd414d18-64d8-4133-9309-4dfd0d448eb7)

Attempted: tinyproxy

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4
shrinking /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4/sbin/tinyproxy
gzipping man pages under /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4/sbin
patching script interpreter paths in /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4
checking for references to /build in /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4...
moving /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4/sbin/* to /nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4/bin
/nix/store/gxmxx3x112gzxvkziwbwcnijynjiv44a-tinyproxy-1.8.4
```
