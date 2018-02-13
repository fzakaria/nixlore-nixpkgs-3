From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix busybox shell: fix config and enable expected features
Date: Tue, 13 Feb 2018 23:35:10 +0000
Message-ID: <34628.c365442619@nixpkgs.nixlore.dev>
In-Reply-To: <34628@nixpkgs.nixlore.dev>
References: <34628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34628#issuecomment-365442619
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this:
````
../include/install-sh -o 1000 -g 100 -m 755 -d /nix/store/fpk1kslcfrn653rh0aqas7dx843ikm0g-attr-2.4.47-bin/bin
../include/install-sh: line 152: getopts: not found
cp: invalid option -- 'o'
Try 'cp --help' for more information.
make[1]: *** [Makefile:32: install] Error 1
make[1]: Leaving directory '/build/attr-2.4.47/attr'
make: *** [Makefile:101: attr-install] Error 2
builder for '/nix/store/1dbzbv563zgb1x21r9gwry5d95236qf2-attr-2.4.47.drv' failed with exit code 2
cannot build derivation '/nix/store/rb05g9y44y13f7vnsnffs8r34xsamhqv-acl-2.2.52.drv': 1 dependencies couldn't be built
````
