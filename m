From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus_sasl: 2.1.26 -> 2.1.27
Date: Sun, 18 Nov 2018 07:34:26 +0000
Message-ID: <50546.c439673648@nixpkgs.nixlore.dev>
In-Reply-To: <50546@nixpkgs.nixlore.dev>
References: <50546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50546#issuecomment-439673648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50546&attempt_id=8315bb75-4299-4088-9736-cb5541a51fd2)

Attempted: cyrus_sasl

Partial log (click to expand)
```
gzipping man pages under /nix/store/n28wkj5ynvk2q4w8hdpfqcyhijal6jzh-cyrus-sasl-2.1.27-man/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n28wkj5ynvk2q4w8hdpfqcyhijal6jzh-cyrus-sasl-2.1.27-man
checking for references to /build/ in /nix/store/n28wkj5ynvk2q4w8hdpfqcyhijal6jzh-cyrus-sasl-2.1.27-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hf76z9k52wk3anpdqsp9pkj8bapnaip8-cyrus-sasl-2.1.27-devdoc
gzipping man pages under /nix/store/hf76z9k52wk3anpdqsp9pkj8bapnaip8-cyrus-sasl-2.1.27-devdoc/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hf76z9k52wk3anpdqsp9pkj8bapnaip8-cyrus-sasl-2.1.27-devdoc
checking for references to /build/ in /nix/store/hf76z9k52wk3anpdqsp9pkj8bapnaip8-cyrus-sasl-2.1.27-devdoc...
/nix/store/acwxngb4mw9ryddyqa33xj5hm9dn3pi0-cyrus-sasl-2.1.27-bin
```
