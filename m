From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librime: 1.2.9 -> 1.3.0
Date: Mon, 12 Mar 2018 02:06:56 +0000
Message-ID: <36808.c372174070@nixpkgs.nixlore.dev>
In-Reply-To: <36808@nixpkgs.nixlore.dev>
References: <36808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36808#issuecomment-372174070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36808&attempt_id=d79217a6-128d-428b-8861-48d906b2a21d)

Attempted: librime

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0
shrinking /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0/bin/rime_dict_manager
shrinking /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0/bin/rime_deployer
shrinking /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0/lib/librime.so.1.3.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0/lib  /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0/bin 
patching script interpreter paths in /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0
checking for references to /tmp/nix-build-librime-1.3.0.drv-0 in /nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0...
/nix/store/ja52h05j475ggcl4ccm9089z20lmlbik-librime-1.3.0
```
