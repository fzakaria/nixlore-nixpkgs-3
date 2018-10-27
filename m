From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.6.0 -> 3.6.1
Date: Sat, 27 Oct 2018 12:30:32 +0000
Message-ID: <49243.c433616316@nixpkgs.nixlore.dev>
In-Reply-To: <49243@nixpkgs.nixlore.dev>
References: <49243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49243#issuecomment-433616316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49243&attempt_id=42371dad-ed4a-4f33-8cd2-e5bbaddde556)

Attempted: matomo

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1/bin
patching script interpreter paths in /nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1
/nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh -e"
/nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vsyc8pi3jahjm0c0ys1by6ck8b3rkvdg-matomo-3.6.1
```
