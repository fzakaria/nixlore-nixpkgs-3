From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add license meta tags
Date: Thu, 16 Aug 2018 10:30:42 +0000
Message-ID: <45077.c413499538@nixpkgs.nixlore.dev>
In-Reply-To: <45077@nixpkgs.nixlore.dev>
References: <45077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45077#issuecomment-413499538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45077&attempt_id=6c7c6cb6-5edc-4ab4-a00e-199337c0b5e0)

Attempted: cron

The following builds were skipped because they don't evaluate on x86_64-darwin: backintime-common, backintime, backintime-qt4

Partial log (click to expand)
```
+ set +x
sh putman.sh crontab.5 /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1/share/man
+ cp crontab.5 /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1/share/man/man5/crontab.5
+ set +x
post-installation fixup
gzipping man pages under /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1/bin  /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1/sbin
patching script interpreter paths in /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1
moving /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1/sbin/* to /nix/store/icf1y1drw7l4mq8qnldgvi40rvls0vjm-cron-4.1/bin
```
