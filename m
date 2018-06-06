From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.5.0 -> 3.5.1
Date: Wed, 06 Jun 2018 07:40:26 +0000
Message-ID: <41540.c394972169@nixpkgs.nixlore.dev>
In-Reply-To: <41540@nixpkgs.nixlore.dev>
References: <41540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41540#issuecomment-394972169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41540&attempt_id=d0e72ffd-130c-453a-9a2c-0da28f5b180b)

Attempted: matomo

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1/bin
patching script interpreter paths in /nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1
/nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh -e"
/nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1...
/nix/store/h6ac1bnnc7w6pk8xfn7032kgh4qday7h-matomo-3.5.1
```
