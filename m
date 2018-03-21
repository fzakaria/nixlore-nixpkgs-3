From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openisns: 0.97 -> 0.98
Date: Wed, 21 Mar 2018 06:10:47 +0000
Message-ID: <37535.c374841755@nixpkgs.nixlore.dev>
In-Reply-To: <37535@nixpkgs.nixlore.dev>
References: <37535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37535#issuecomment-374841755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37535&attempt_id=6d35f304-49ae-4721-971a-3063ecb078a2)

Attempted: openisns

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/fabx95vlf0nyw2dvsq2zjsv8j2vdqs12-open-isns-0.98
checking for references to /build in /nix/store/fabx95vlf0nyw2dvsq2zjsv8j2vdqs12-open-isns-0.98...
moving /nix/store/fabx95vlf0nyw2dvsq2zjsv8j2vdqs12-open-isns-0.98/sbin/* to /nix/store/fabx95vlf0nyw2dvsq2zjsv8j2vdqs12-open-isns-0.98/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/68wif2hzkxkydx224jcn1df5w04z0zrl-open-isns-0.98-lib
shrinking /nix/store/68wif2hzkxkydx224jcn1df5w04z0zrl-open-isns-0.98-lib/lib/libisns.so.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/68wif2hzkxkydx224jcn1df5w04z0zrl-open-isns-0.98-lib/lib
patching script interpreter paths in /nix/store/68wif2hzkxkydx224jcn1df5w04z0zrl-open-isns-0.98-lib
checking for references to /build in /nix/store/68wif2hzkxkydx224jcn1df5w04z0zrl-open-isns-0.98-lib...
/nix/store/fabx95vlf0nyw2dvsq2zjsv8j2vdqs12-open-isns-0.98
```
