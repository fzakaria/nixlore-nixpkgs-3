From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.22 -> 1.23
Date: Fri, 26 Oct 2018 22:57:45 +0000
Message-ID: <49191.c433564574@nixpkgs.nixlore.dev>
In-Reply-To: <49191@nixpkgs.nixlore.dev>
References: <49191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49191#issuecomment-433564574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49191&attempt_id=03e576ce-15a0-4532-864e-8e2f3e3a2fb1)

Attempted: fakeroot, hylafaxplus

Partial log (click to expand)
```
shrinking /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1/bin/faxmail
shrinking /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1/bin/faxcover
shrinking /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1/bin/faxalter
gzipping man pages under /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1/lib  /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1/bin
patching script interpreter paths in /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1
checking for references to /build in /nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1...
/nix/store/4kg403ahx167zgrqd64zi6vl8zipffki-fakeroot-1.23
/nix/store/7y17q8v5mrn62gqrz6a4gcgzbzggphf0-hylafaxplus-5.6.1
```
