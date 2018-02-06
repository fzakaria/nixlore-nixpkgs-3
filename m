From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: add libcxx to default LDFLAGS and CPPFLAGS on Darwin
Date: Tue, 06 Feb 2018 22:30:32 +0000
Message-ID: <34651.c363587375@nixpkgs.nixlore.dev>
In-Reply-To: <34651@nixpkgs.nixlore.dev>
References: <34651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34651#issuecomment-363587375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34651&attempt_id=28d20f21-d44e-456e-88a7-c143f8f23329)

Partial log (click to expand)
```
** testing if installed package can be loaded
* DONE (rstan)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mdbi0q88hcx7zwjw5sj4jgvwznmim3i6-r-rstan-2.16.2
shrinking /nix/store/mdbi0q88hcx7zwjw5sj4jgvwznmim3i6-r-rstan-2.16.2/library/rstan/libs/rstan.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/mdbi0q88hcx7zwjw5sj4jgvwznmim3i6-r-rstan-2.16.2
checking for references to /tmp/nix-build-r-rstan-2.16.2.drv-0 in /nix/store/mdbi0q88hcx7zwjw5sj4jgvwznmim3i6-r-rstan-2.16.2...
/nix/store/r24jkaa4vqwxhqi244110bj9yscisdbs-R-3.4.3
/nix/store/mdbi0q88hcx7zwjw5sj4jgvwznmim3i6-r-rstan-2.16.2
```
