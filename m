From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.6.0 -> 3.6.1
Date: Sat, 27 Oct 2018 11:45:19 +0000
Message-ID: <49243.c433613522@nixpkgs.nixlore.dev>
In-Reply-To: <49243@nixpkgs.nixlore.dev>
References: <49243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49243#issuecomment-433613522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49243&attempt_id=9ec366f5-84bf-4455-b479-7b850ab57b7e)

Attempted: matomo

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1/bin
patching script interpreter paths in /nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1
/nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh -e"
/nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1...
/nix/store/h9619p1k6hfc75vb3kqqv47d7d31h2fi-matomo-3.6.1
```
