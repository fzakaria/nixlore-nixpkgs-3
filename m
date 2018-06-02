From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: fix environment bugs
Date: Sat, 02 Jun 2018 17:37:16 +0000
Message-ID: <41371.c394104075@nixpkgs.nixlore.dev>
In-Reply-To: <41371@nixpkgs.nixlore.dev>
References: <41371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-394104075
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41371&attempt_id=40aa98af-7578-445f-9b02-dcdf8212b393)

Attempted: passExtensions.pass-import

Partial log (click to expand)
```
pass-import is installed succesfully

post-installation fixup
gzipping man pages under /nix/store/6zh8iyd7mw6kl6vlw2acshjbg7pyi1xm-pass-import-2.2/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6zh8iyd7mw6kl6vlw2acshjbg7pyi1xm-pass-import-2.2/lib
patching script interpreter paths in /nix/store/6zh8iyd7mw6kl6vlw2acshjbg7pyi1xm-pass-import-2.2
/nix/store/6zh8iyd7mw6kl6vlw2acshjbg7pyi1xm-pass-import-2.2/lib/password-store/extensions/import.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/6zh8iyd7mw6kl6vlw2acshjbg7pyi1xm-pass-import-2.2/lib/password-store/import/import.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bk112qbk195h53yzw5jq2c2zj3kfc3sa-python3-3.6.5-env/bin/python3"
/nix/store/6zh8iyd7mw6kl6vlw2acshjbg7pyi1xm-pass-import-2.2
```
