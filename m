From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fd: 6.2.0 -> 6.3.0
Date: Sat, 10 Feb 2018 23:52:37 +0000
Message-ID: <34820.c364705962@nixpkgs.nixlore.dev>
In-Reply-To: <34820@nixpkgs.nixlore.dev>
References: <34820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34820#issuecomment-364705962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34820&attempt_id=2c428888-54f5-4bd0-a329-39af353c6824)

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0/man to /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0
shrinking /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0/bin/fd
gzipping man pages under /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0/bin
patching script interpreter paths in /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0
checking for references to /build in /nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0...
/nix/store/h89503rjqssd0imfx6h6xl2lpi9qiq4s-fd-6.3.0
```
