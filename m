From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: 1.8 -> 1.9
Date: Fri, 03 Aug 2018 07:53:32 +0000
Message-ID: <44387.c410175452@nixpkgs.nixlore.dev>
In-Reply-To: <44387@nixpkgs.nixlore.dev>
References: <44387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44387#issuecomment-410175452
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44387&attempt_id=50b4313e-144d-456f-8fbc-74ae016fc384)

Attempted: bcal

Partial log (click to expand)
```
rm -f bcal.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kyjrjgzzazd7vywjvqgrldn9yg7vwdl3-bcal-1.9
shrinking /nix/store/kyjrjgzzazd7vywjvqgrldn9yg7vwdl3-bcal-1.9/bin/bcal
gzipping man pages under /nix/store/kyjrjgzzazd7vywjvqgrldn9yg7vwdl3-bcal-1.9/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kyjrjgzzazd7vywjvqgrldn9yg7vwdl3-bcal-1.9/bin
patching script interpreter paths in /nix/store/kyjrjgzzazd7vywjvqgrldn9yg7vwdl3-bcal-1.9
checking for references to /build in /nix/store/kyjrjgzzazd7vywjvqgrldn9yg7vwdl3-bcal-1.9...
/nix/store/kyjrjgzzazd7vywjvqgrldn9yg7vwdl3-bcal-1.9
```
