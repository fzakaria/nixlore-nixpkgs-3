From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Thu, 28 Jun 2018 20:23:37 +0000
Message-ID: <41722.c401161709@nixpkgs.nixlore.dev>
In-Reply-To: <41722@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#issuecomment-401161709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41722&attempt_id=91bfc286-75dd-4324-a2ed-7f6d73ccc92d)

Attempted: hiawatha

Partial log (click to expand)
```
-- Installing: /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/var/log/hiawatha
-- Installing: /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/var/run
-- Installing: /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/var/lib/hiawatha
post-installation fixup
gzipping man pages under /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/bin  /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/sbin
patching script interpreter paths in /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1
moving /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/sbin/* to /nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1/bin
/nix/store/sxvapa8vysai6gakq74zfr1x7y1layb7-hiawatha-10.8.1
```
