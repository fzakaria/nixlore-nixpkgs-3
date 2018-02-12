From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxipng: init at 1.0.0
Date: Mon, 12 Feb 2018 00:13:01 +0000
Message-ID: <34829.c364804017@nixpkgs.nixlore.dev>
In-Reply-To: <34829@nixpkgs.nixlore.dev>
References: <34829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34829#issuecomment-364804017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34829&attempt_id=621141ec-2bb3-4809-8a20-dc9c9a29f1fe)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wgpkhz6g5hxv6nna7bsfifq33m5hnbyb-oxipng-1.0.0
shrinking /nix/store/wgpkhz6g5hxv6nna7bsfifq33m5hnbyb-oxipng-1.0.0/bin/oxipng
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wgpkhz6g5hxv6nna7bsfifq33m5hnbyb-oxipng-1.0.0/bin 
patching script interpreter paths in /nix/store/wgpkhz6g5hxv6nna7bsfifq33m5hnbyb-oxipng-1.0.0
checking for references to /tmp/nix-build-oxipng-1.0.0.drv-0 in /nix/store/wgpkhz6g5hxv6nna7bsfifq33m5hnbyb-oxipng-1.0.0...
/nix/store/wgpkhz6g5hxv6nna7bsfifq33m5hnbyb-oxipng-1.0.0
```
