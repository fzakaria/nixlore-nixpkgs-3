From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom-beta: 1.28.0-beta2 -> 1.28.0-beta3
Date: Wed, 06 Jun 2018 18:30:34 +0000
Message-ID: <41597.c395168978@nixpkgs.nixlore.dev>
In-Reply-To: <41597@nixpkgs.nixlore.dev>
References: <41597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41597#issuecomment-395168978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41597&attempt_id=d377d902-4360-4fcf-ab50-e058aa76dc22)

Attempted: atom-beta

Partial log (click to expand)
```
/nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3/share/atom-beta/resources/app/apm/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3/share/atom-beta/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3/share/atom-beta/resources/app/apm/script/postinstall.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3/share/atom-beta/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3...
cannot find section .dynamic
file /nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/q737wclmi35f9r25q6d8n6bsdvvpdd1j-atom-beta-1.28.0-beta3
```
