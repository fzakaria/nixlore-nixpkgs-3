From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 20:46:40 +0000
Message-ID: <39464.c384783674@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384783674
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39464&attempt_id=6da82d3f-18aa-4712-8d65-bfcdeec04b8d)

Attempted: stdenv

Partial log (click to expand)
```
shrinking /nix/store/wy2jq4zrrihg6275lhzah7ybipd0fbym-findutils-4.6.0/libexec/code
shrinking /nix/store/wy2jq4zrrihg6275lhzah7ybipd0fbym-findutils-4.6.0/libexec/bigram
gzipping man pages under /nix/store/wy2jq4zrrihg6275lhzah7ybipd0fbym-findutils-4.6.0/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/wy2jq4zrrihg6275lhzah7ybipd0fbym-findutils-4.6.0/libexec  /nix/store/wy2jq4zrrihg6275lhzah7ybipd0fbym-findutils-4.6.0/bin
checking for references to /build in /nix/store/wy2jq4zrrihg6275lhzah7ybipd0fbym-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/kskmgg7x0pmmfhd7xkyzpdvhymprl5f9-findutils-4.6.0-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/kskmgg7x0pmmfhd7xkyzpdvhymprl5f9-findutils-4.6.0-info...
building '/nix/store/jbc443g8s87x6rvadw7li18ayk53gc5w-stdenv-linux.drv'...
```
