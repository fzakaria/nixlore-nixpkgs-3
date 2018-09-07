From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.5.1 -> 3.6.0
Date: Fri, 07 Sep 2018 00:25:07 +0000
Message-ID: <46242.c419282353@nixpkgs.nixlore.dev>
In-Reply-To: <46242@nixpkgs.nixlore.dev>
References: <46242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46242#issuecomment-419282353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46242&attempt_id=70f28d21-3799-4b73-98d0-0a8e967ce0b2)

Attempted: matomo

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0/bin
patching script interpreter paths in /nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0
/nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh -e"
/nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0...
/nix/store/4fzz4v1sk7xr8kilrdljqafnlkagg1jv-matomo-3.6.0
```
