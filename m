From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8192eu: init at 4.4.1
Date: Thu, 22 Feb 2018 23:44:48 +0000
Message-ID: <35356.c367861508@nixpkgs.nixlore.dev>
In-Reply-To: <35356@nixpkgs.nixlore.dev>
References: <35356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35356#issuecomment-367861508
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35356&attempt_id=fd9a569c-f85e-435a-8fb4-df3b8b9eb355)

Partial log (click to expand)
```
  LD [M]  /tmp/nix-build-rtl8192eu-4.14.20-4.4.1.drv-0/source/8192eu.ko
make[1]: Leaving directory '/nix/store/9bi9n8b4w3lw7741nav2ln5svmv61lpr-linux-4.14.20-dev/lib/modules/4.14.20/build'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1gvvvbgjz5xbz853yfis7drwpmm6sm35-rtl8192eu-4.14.20-4.4.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1gvvvbgjz5xbz853yfis7drwpmm6sm35-rtl8192eu-4.14.20-4.4.1/lib 
patching script interpreter paths in /nix/store/1gvvvbgjz5xbz853yfis7drwpmm6sm35-rtl8192eu-4.14.20-4.4.1
checking for references to /tmp/nix-build-rtl8192eu-4.14.20-4.4.1.drv-0 in /nix/store/1gvvvbgjz5xbz853yfis7drwpmm6sm35-rtl8192eu-4.14.20-4.4.1...
/nix/store/1gvvvbgjz5xbz853yfis7drwpmm6sm35-rtl8192eu-4.14.20-4.4.1
```
