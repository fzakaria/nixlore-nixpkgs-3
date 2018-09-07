From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.5.1 -> 3.6.0
Date: Fri, 07 Sep 2018 00:25:17 +0000
Message-ID: <46242.c419282376@nixpkgs.nixlore.dev>
In-Reply-To: <46242@nixpkgs.nixlore.dev>
References: <46242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46242#issuecomment-419282376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46242&attempt_id=c88e6bbf-a932-4cd7-948e-97a4c2a80c0a)

Attempted: matomo

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0/bin
patching script interpreter paths in /nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0
/nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0/share/misc/composer/build-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0/share/misc/composer/clean-xhprof.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0/share/misc/cron/archive.sh: interpreter directive changed from "/bin/sh -e" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh -e"
/nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0/share/vendor/leafo/lessphp/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0/share/vendor/pear/archive_tar/sync-php4: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/pgcgz96ql1vhbj5grsgizr4n2s7aavb8-matomo-3.6.0
```
