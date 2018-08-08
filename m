From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2018-05-21 -> 2018-08-05
Date: Wed, 08 Aug 2018 22:11:31 +0000
Message-ID: <44706.c411569612@nixpkgs.nixlore.dev>
In-Reply-To: <44706@nixpkgs.nixlore.dev>
References: <44706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44706#issuecomment-411569612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44706&attempt_id=c9a0c61e-4089-4d38-9e98-4a4b403dc1f9)

Attempted: kakoune

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05
shrinking /nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05/bin/kak
gzipping man pages under /nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05/bin
patching script interpreter paths in /nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05
checking for references to /build in /nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05...
/nix/store/pr94w0lfv31680bp1z8p037h2gviqs8x-kakoune-unstable-2018-08-05
```
