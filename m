From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.4.0 -> 3.5.0
Date: Sun, 13 May 2018 15:45:45 +0000
Message-ID: <40439.c388636253@nixpkgs.nixlore.dev>
In-Reply-To: <40439@nixpkgs.nixlore.dev>
References: <40439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40439#issuecomment-388636253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40439&attempt_id=172fb135-ee5f-452f-a5b7-606a8a474bef)

Attempted: matomo

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0/bin
patching script interpreter paths in /nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0
/nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0/share/vendor/maxmind/web-service-common/dev-bin/release.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh -e"
/nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0...
/nix/store/x5g8affw5wl2ppwbdwlip70gprhijmr4-matomo-3.5.0
```
