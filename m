From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd cross compilation
Date: Mon, 26 Feb 2018 12:43:33 +0000
Message-ID: <35666.c368488123@nixpkgs.nixlore.dev>
In-Reply-To: <35666@nixpkgs.nixlore.dev>
References: <35666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35666#issuecomment-368488123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35666&attempt_id=565ba0cd-e7ec-4b0c-acb3-3ed664ca6858)

Partial log (click to expand)
```
warning: working around a Linux kernel bug by creating a hole of 2093056 bytes in ‘/nix/store/bb4d0d0cifbydqnajhj0n7k10smff3l0-systemd-237/lib/systemd/systemd-modules-load’
warning: working around a Linux kernel bug by creating a hole of 2088960 bytes in ‘/nix/store/bb4d0d0cifbydqnajhj0n7k10smff3l0-systemd-237/lib/systemd/systemd-socket-proxyd’
not an ELF executable
not an ELF executable
/nix/store/71s47qcwki818zwmj341lc1vh48qwq75-libapparmor-2.12.0
/nix/store/ygphd9gq0ac18jcf3w2s4kl1f36kypqy-libgcrypt-1.8.2
/nix/store/9fq9y3vd8047g1n0lllrmb6xc4l812vw-libidn2-2.0.4-bin
/nix/store/qrj8dgi1c1if6fh31qprwg3ninmdbcc6-lzip-1.19
/nix/store/i2v2kq3kn24ag8rlww8lwf0pfk8az517-meson-0.44.0
/nix/store/bb4d0d0cifbydqnajhj0n7k10smff3l0-systemd-237
```
