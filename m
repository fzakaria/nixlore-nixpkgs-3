From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lastpass-cli: 1.2.2 -> 1.3.1 (18.03)
Date: Thu, 21 Jun 2018 09:20:42 +0000
Message-ID: <42316.c399035351@nixpkgs.nixlore.dev>
In-Reply-To: <42316@nixpkgs.nixlore.dev>
References: <42316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42316#issuecomment-399035351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42316&attempt_id=b637035f-86aa-402a-9bb4-cb456de86dc4)

Attempted: lastpass-cli

Partial log (click to expand)
```
install: creating directory '/nix/store/6x1yjij1pnqii6sfza6npi3gahdg2ywr-lastpass-cli-1.3.1/share/man'
install: creating directory '/nix/store/6x1yjij1pnqii6sfza6npi3gahdg2ywr-lastpass-cli-1.3.1/share/man/man1'
'/tmp/nix-build-lastpass-cli-1.3.1.drv-0/source/build/lpass.1' -> '/nix/store/6x1yjij1pnqii6sfza6npi3gahdg2ywr-lastpass-cli-1.3.1/share/man/man1/lpass.1'
[100%] Built target install-doc
post-installation fixup
gzipping man pages under /nix/store/6x1yjij1pnqii6sfza6npi3gahdg2ywr-lastpass-cli-1.3.1/share/man/
strip is /nix/store/bvxfljaqw2qnkd7n1ab88bd67x4giwld-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6x1yjij1pnqii6sfza6npi3gahdg2ywr-lastpass-cli-1.3.1/bin
patching script interpreter paths in /nix/store/6x1yjij1pnqii6sfza6npi3gahdg2ywr-lastpass-cli-1.3.1
/nix/store/6x1yjij1pnqii6sfza6npi3gahdg2ywr-lastpass-cli-1.3.1
```
