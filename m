From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Sun, 20 May 2018 01:30:44 +0000
Message-ID: <40771.c390451046@nixpkgs.nixlore.dev>
In-Reply-To: <40771@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#issuecomment-390451046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40771&attempt_id=248a972a-2b6d-450b-a24e-bc0b95b78073)

Attempted: standard-tar

Partial log (click to expand)
```
checking whether /bin/bosh is a working shell... no
checking whether /opt/schily/bin/bosh is a working shell... no
checking for cc... clang
checking for gcc... (cached) clang
checking whether the C compiler (clang   -O   -Llibs/i386-darwin-clang -L/usr/local/lib -framework IOKit -framework CoreFoundation) works... no
configure: error: installation or configuration problem: C compiler cannot create executables.
RULES/rules.cnf:70: incs/i386-darwin-clang/rules.cnf: No such file or directory
make: *** [RULES/rules.cnf:59: incs/i386-darwin-clang/rules.cnf] Error 1
builder for '/nix/store/zrj0vhrs84831nw7r68pkkc7ai898cq2-star-1.5.3.drv' failed with exit code 2
error: build of '/nix/store/zrj0vhrs84831nw7r68pkkc7ai898cq2-star-1.5.3.drv' failed
```
