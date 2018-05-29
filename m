From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] remove some format hardenings
Date: Tue, 29 May 2018 03:53:51 +0000
Message-ID: <41192.c392645603@nixpkgs.nixlore.dev>
In-Reply-To: <41192@nixpkgs.nixlore.dev>
References: <41192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41192#issuecomment-392645603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41192&attempt_id=2038e6de-44c9-4d3b-b600-06f4e45b1b0e)

Attempted: a52dec, libgdiplus, tinyxml

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4/man to /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4
shrinking /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4/bin/a52dec
shrinking /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4/bin/extract_a52
gzipping man pages under /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4/lib  /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4/bin
patching script interpreter paths in /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4
checking for references to /build in /nix/store/wrfqv2j2z9jzrgp2jln0k9q246lzir3s-a52dec-0.7.4p4...
```
