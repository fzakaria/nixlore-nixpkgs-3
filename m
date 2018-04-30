From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gllvm: 2018-02-09 -> 2018-04-28 (~= 1.0.2)
Date: Mon, 30 Apr 2018 16:19:54 +0000
Message-ID: <39723.c385450038@nixpkgs.nixlore.dev>
In-Reply-To: <39723@nixpkgs.nixlore.dev>
References: <39723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39723#issuecomment-385450038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39723&attempt_id=d4259f5a-ad6d-4a15-a7b6-d09cb9d27e01)

Attempted: gllvm

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/qjqx4nldr4wv663w81nhzzsli4qpicdf-gllvm-2018-04-28
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qjqx4nldr4wv663w81nhzzsli4qpicdf-gllvm-2018-04-28
/nix/store/qjqx4nldr4wv663w81nhzzsli4qpicdf-gllvm-2018-04-28/share/go/src/github.com/SRI-CSL/gllvm/.travis/test.sh: interpreter directive changed from "/bin/bash -x" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash -x"
checking for references to /build in /nix/store/qjqx4nldr4wv663w81nhzzsli4qpicdf-gllvm-2018-04-28...
/nix/store/plqcj2xwkq3zabn2j74cci1dh3gzwzly-gllvm-2018-04-28-bin
```
