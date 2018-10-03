From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osl: 1.9.9 -> 1.9.10
Date: Wed, 03 Oct 2018 12:13:58 +0000
Message-ID: <47742.c426614710@nixpkgs.nixlore.dev>
In-Reply-To: <47742@nixpkgs.nixlore.dev>
References: <47742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47742#issuecomment-426614710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47742&attempt_id=d1c6976c-fdf5-4bd0-93c9-09ac8d09a15a)

Attempted: osl

Partial log (click to expand)
```
shrinking /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/lib/osl.imageio.so.1.9.10
shrinking /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/lib/libtestshade.so.1.9.10
shrinking /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/lib/liboslnoise.so.1.9.10
shrinking /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/lib/liboslexec.so.1.9.10
shrinking /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/lib/liboslquery.so.1.9.10
shrinking /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/lib/liboslcomp.so.1.9.10
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/lib  /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10/bin
patching script interpreter paths in /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10
checking for references to /build in /nix/store/n1sn85csl0kbijlqvbn4wq6wbk6qj4gi-openshadinglanguage-1.9.10...
```
