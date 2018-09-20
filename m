From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20180904 -> 0.0.20180918
Date: Thu, 20 Sep 2018 05:53:27 +0000
Message-ID: <46933.c423048739@nixpkgs.nixlore.dev>
In-Reply-To: <46933@nixpkgs.nixlore.dev>
References: <46933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46933#issuecomment-423048739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46933&attempt_id=7083eb8f-0bf4-4eaf-b1de-94306b103e06)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918
shrinking /nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918/bin/wg
gzipping man pages under /nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918/lib  /nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918/bin
patching script interpreter paths in /nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918
/nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918...
/nix/store/hdwd5n3lcxjn4nzmhqw52m7g9k87hqi5-wireguard-tools-0.0.20180918
```
