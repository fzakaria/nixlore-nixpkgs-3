From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charybdis: 4.1 -> 4.1.1
Date: Fri, 24 Aug 2018 20:12:53 +0000
Message-ID: <45606.c415870068@nixpkgs.nixlore.dev>
In-Reply-To: <45606@nixpkgs.nixlore.dev>
References: <45606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45606#issuecomment-415870068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45606&attempt_id=778501b6-a91b-4a69-9b30-c9259004c235)

Attempted: charybdis

Partial log (click to expand)
```
test -d /nix/store/2fp7q5hpikp9jwd2ayr4nq3dx3pr48i6-charybdis-4.1.1/logs || mkdir -p /nix/store/2fp7q5hpikp9jwd2ayr4nq3dx3pr48i6-charybdis-4.1.1/logs
make[4]: Leaving directory '/private/tmp/nix-build-charybdis-4.1.1.drv-0/source'
make[3]: Leaving directory '/private/tmp/nix-build-charybdis-4.1.1.drv-0/source'
make[2]: Leaving directory '/private/tmp/nix-build-charybdis-4.1.1.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-charybdis-4.1.1.drv-0/source'
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2fp7q5hpikp9jwd2ayr4nq3dx3pr48i6-charybdis-4.1.1/lib  /nix/store/2fp7q5hpikp9jwd2ayr4nq3dx3pr48i6-charybdis-4.1.1/bin
patching script interpreter paths in /nix/store/2fp7q5hpikp9jwd2ayr4nq3dx3pr48i6-charybdis-4.1.1
/nix/store/2fp7q5hpikp9jwd2ayr4nq3dx3pr48i6-charybdis-4.1.1
```
