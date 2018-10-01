From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bitlbee: add pam option
Date: Mon, 01 Oct 2018 17:43:29 +0000
Message-ID: <47603.c425997983@nixpkgs.nixlore.dev>
In-Reply-To: <47603@nixpkgs.nixlore.dev>
References: <47603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47603#issuecomment-425997983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47603&attempt_id=d52f195a-87b1-42e7-9e97-967e7677143d)

Attempted: bitlbee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1
shrinking /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1/sbin/bitlbee
gzipping man pages under /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1/lib  /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1/sbin
patching script interpreter paths in /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1
checking for references to /build in /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1...
moving /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1/sbin/* to /nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1/bin
/nix/store/jhd1jvikajv8bj6vqkjv4niy4h3s1avz-bitlbee-3.5.1
```
