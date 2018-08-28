From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Tue, 28 Aug 2018 16:11:55 +0000
Message-ID: <45432.c416646690@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416646690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=58fae4c2-0b75-4162-99d7-2f7446d8ede8)

Attempted: texlive.bin.core, texlive.bin.core-big

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/vb7yvmh03jpp43kgq8j06clqbgcypp83-texlive-core-big.bin-2018-luatex
checking for references to /build in /nix/store/vb7yvmh03jpp43kgq8j06clqbgcypp83-texlive-core-big.bin-2018-luatex...
shrinking RPATHs of ELF executables and libraries in /nix/store/k12vgcxnaz5jpqjabijss9hf3rc6alkr-texlive-core-big.bin-2018-xetex
shrinking /nix/store/k12vgcxnaz5jpqjabijss9hf3rc6alkr-texlive-core-big.bin-2018-xetex/bin/xetex
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k12vgcxnaz5jpqjabijss9hf3rc6alkr-texlive-core-big.bin-2018-xetex/bin
patching script interpreter paths in /nix/store/k12vgcxnaz5jpqjabijss9hf3rc6alkr-texlive-core-big.bin-2018-xetex
checking for references to /build in /nix/store/k12vgcxnaz5jpqjabijss9hf3rc6alkr-texlive-core-big.bin-2018-xetex...
/nix/store/zakaclix79j4x0nd81636gsx9pk54p7q-texlive-bin-2018
/nix/store/3nk8q3np4qh7gmwfp9p0rvzi6vkwdzd2-texlive-core-big.bin-2018
```
