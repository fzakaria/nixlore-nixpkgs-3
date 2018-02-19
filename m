From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppl: fix build
Date: Mon, 19 Feb 2018 18:06:00 +0000
Message-ID: <35192.c366767339@nixpkgs.nixlore.dev>
In-Reply-To: <35192@nixpkgs.nixlore.dev>
References: <35192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35192#issuecomment-366767339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35192&attempt_id=bc375e9d-d719-4200-9147-025e7f49e319)

Partial log (click to expand)
```
shrinking /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2/bin/ppl-config
shrinking /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2/bin/ppl_lcdd
shrinking /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2/lib/libppl.so.14.0.0
shrinking /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2/lib/libppl_c.so.4.0.0
gzipping man pages under /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2/lib  /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2/bin 
patching script interpreter paths in /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2
checking for references to /tmp/nix-build-ppl-1.2.drv-0 in /nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2...
/nix/store/154kl2vzzwip4g9a6p8q9jk66c2pmpfi-ppl-1.2
```
