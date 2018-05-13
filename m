From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.4.0 -> 3.5.0
Date: Sun, 13 May 2018 15:45:25 +0000
Message-ID: <40439.c388636238@nixpkgs.nixlore.dev>
In-Reply-To: <40439@nixpkgs.nixlore.dev>
References: <40439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40439#issuecomment-388636238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40439&attempt_id=b4d68484-c9d8-4b3a-99dc-1776f6541d21)

Attempted: matomo

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0/bin
patching script interpreter paths in /nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0
/nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh -e"
/nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0/share/vendor/maxmind/web-service-common/dev-bin/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0...
/nix/store/02f2vwj2z7rpdrsh09fb65fzc9g988lc-matomo-3.5.0
```
