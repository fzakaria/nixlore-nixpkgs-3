From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.10 -> 0.9.11
Date: Tue, 13 Feb 2018 22:49:05 +0000
Message-ID: <34920.c365432102@nixpkgs.nixlore.dev>
In-Reply-To: <34920@nixpkgs.nixlore.dev>
References: <34920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34920#issuecomment-365432102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34920&attempt_id=d965de32-9f51-4b0d-aa89-4def6ebe9463)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-smenu-v0.9.11.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6naan7gg8xigkfqghhfi0ajbrydpzckq-smenu-v0.9.11
shrinking /nix/store/6naan7gg8xigkfqghhfi0ajbrydpzckq-smenu-v0.9.11/bin/smenu
gzipping man pages under /nix/store/6naan7gg8xigkfqghhfi0ajbrydpzckq-smenu-v0.9.11/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6naan7gg8xigkfqghhfi0ajbrydpzckq-smenu-v0.9.11/bin 
patching script interpreter paths in /nix/store/6naan7gg8xigkfqghhfi0ajbrydpzckq-smenu-v0.9.11
checking for references to /tmp/nix-build-smenu-v0.9.11.drv-0 in /nix/store/6naan7gg8xigkfqghhfi0ajbrydpzckq-smenu-v0.9.11...
/nix/store/6naan7gg8xigkfqghhfi0ajbrydpzckq-smenu-v0.9.11
```
