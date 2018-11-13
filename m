From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.2.1 -> 0.2.3
Date: Tue, 13 Nov 2018 21:41:03 +0000
Message-ID: <50326.c438448387@nixpkgs.nixlore.dev>
In-Reply-To: <50326@nixpkgs.nixlore.dev>
References: <50326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50326#issuecomment-438448387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50326&attempt_id=21559c0a-2466-4f76-b798-5cb50437c4b8)

Attempted: alacritty

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/9iqlnqllx3ia30ajkx88yin2bqpv7339-alacritty-0.2.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9iqlnqllx3ia30ajkx88yin2bqpv7339-alacritty-0.2.3/bin
patching script interpreter paths in /nix/store/9iqlnqllx3ia30ajkx88yin2bqpv7339-alacritty-0.2.3
checking for references to /build in /nix/store/9iqlnqllx3ia30ajkx88yin2bqpv7339-alacritty-0.2.3...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kwlapizql3fqy33p4a05zmcxfnzvlvvw-alacritty-0.2.3-terminfo
checking for references to /build in /nix/store/kwlapizql3fqy33p4a05zmcxfnzvlvvw-alacritty-0.2.3-terminfo...
/nix/store/9iqlnqllx3ia30ajkx88yin2bqpv7339-alacritty-0.2.3
```
