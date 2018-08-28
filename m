From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 1.4.0 -> 1.4.1
Date: Tue, 28 Aug 2018 13:18:59 +0000
Message-ID: <45706.c416580790@nixpkgs.nixlore.dev>
In-Reply-To: <45706@nixpkgs.nixlore.dev>
References: <45706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45706#issuecomment-416580790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45706&attempt_id=b5eef15b-4438-4a58-b47d-938f5425690f)

Attempted: micro

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/07yrlzbbfdxsjc0aj8kzjnl9fqjlry7r-micro-1.4.1-bin
shrinking /nix/store/07yrlzbbfdxsjc0aj8kzjnl9fqjlry7r-micro-1.4.1-bin/bin/micro
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07yrlzbbfdxsjc0aj8kzjnl9fqjlry7r-micro-1.4.1-bin/bin
patching script interpreter paths in /nix/store/07yrlzbbfdxsjc0aj8kzjnl9fqjlry7r-micro-1.4.1-bin
checking for references to /build in /nix/store/07yrlzbbfdxsjc0aj8kzjnl9fqjlry7r-micro-1.4.1-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/07yrlzbbfdxsjc0aj8kzjnl9fqjlry7r-micro-1.4.1-bin
```
