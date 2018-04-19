From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grepcidr: Init at 2.0
Date: Thu, 19 Apr 2018 13:54:46 +0000
Message-ID: <38685.c382744824@nixpkgs.nixlore.dev>
In-Reply-To: <38685@nixpkgs.nixlore.dev>
References: <38685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38685#issuecomment-382744824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38685&attempt_id=4b988a2f-2347-4825-aaa0-1a24c75e28a1)

Attempted: grepcidr

Partial log (click to expand)
```
install -m 0644 grepcidr.1 /nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0/share/man/man1/grepcidr.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0
shrinking /nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0/bin/grepcidr
gzipping man pages under /nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0/bin
patching script interpreter paths in /nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0
checking for references to /build in /nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0...
/nix/store/ii2b0w1pmqri4g1k3s8q0r69nmkj0lm0-grepcidr-2.0
```
