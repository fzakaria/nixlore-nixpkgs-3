From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: 0.6.1 -> 0.6.2
Date: Thu, 22 Nov 2018 18:32:23 +0000
Message-ID: <50530.c441100779@nixpkgs.nixlore.dev>
In-Reply-To: <50530@nixpkgs.nixlore.dev>
References: <50530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50530#issuecomment-441100779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50530&attempt_id=604950c9-981b-4d3f-a28f-7b291bf3100f)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2/libexec/c-lightning/lightning_closingd
shrinking /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2/libexec/c-lightning/lightning_channeld
shrinking /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2/bin/lightningd
shrinking /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2/bin/lightning-cli
gzipping man pages under /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2/libexec  /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2/bin
patching script interpreter paths in /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2
checking for references to /build in /nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2...
/nix/store/cln3iqwjq1kri8jppfmc5vh5rcrds0f1-clightning-0.6.2
```
