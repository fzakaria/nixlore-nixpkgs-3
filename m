From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: 2.1.7 -> 2.2.0
Date: Thu, 30 Aug 2018 21:46:16 +0000
Message-ID: <45816.c417477430@nixpkgs.nixlore.dev>
In-Reply-To: <45816@nixpkgs.nixlore.dev>
References: <45816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45816#issuecomment-417477430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45816&attempt_id=d36e6840-4d1c-4204-a0ae-89b52ed2bad6)

Attempted: minizinc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0
shrinking /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0/bin/mzn2doc
shrinking /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0/bin/solns2out
shrinking /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0/bin/mzn2fzn
shrinking /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0/bin/minizinc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0/lib  /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0/bin
patching script interpreter paths in /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0
checking for references to /build in /nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0...
/nix/store/8qcp6vmprdjb1i9xq4hpg21cjadrc38b-minizinc-2.2.0
```
