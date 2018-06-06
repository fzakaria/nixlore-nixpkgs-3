From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.5.0 -> 3.5.1
Date: Wed, 06 Jun 2018 07:40:40 +0000
Message-ID: <41540.c394972241@nixpkgs.nixlore.dev>
In-Reply-To: <41540@nixpkgs.nixlore.dev>
References: <41540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41540#issuecomment-394972241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41540&attempt_id=7039da2f-3ba7-49c1-9a07-e898c86c8013)

Attempted: matomo

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1/bin
patching script interpreter paths in /nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1
/nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/bash"
/nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh -e"
/nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1...
/nix/store/r4kflygmbi1z0vl2gp5b64h5dnbw0zps-matomo-3.5.1
```
