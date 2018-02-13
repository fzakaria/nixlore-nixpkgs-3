From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep: 0.7.1 -> 0.8.0, install shell completions
Date: Tue, 13 Feb 2018 14:42:06 +0000
Message-ID: <34888.c365286560@nixpkgs.nixlore.dev>
In-Reply-To: <34888@nixpkgs.nixlore.dev>
References: <34888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34888#issuecomment-365286560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34888&attempt_id=b44efe94-f32a-48d3-be65-faa20582d27e)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0/man to /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0
shrinking /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0/bin/rg
gzipping man pages under /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0/bin 
patching script interpreter paths in /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0
checking for references to /tmp/nix-build-ripgrep-0.8.0.drv-0 in /nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0...
/nix/store/wg86xpzayw3gfb78isqdzicp0yfsqk0l-ripgrep-0.8.0
```
