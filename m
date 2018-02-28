From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmtouch: 1.1.0 -> 1.3.0
Date: Wed, 28 Feb 2018 05:07:20 +0000
Message-ID: <36086.c369123137@nixpkgs.nixlore.dev>
In-Reply-To: <36086@nixpkgs.nixlore.dev>
References: <36086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36086#issuecomment-369123137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36086&attempt_id=d903a68f-3a7c-4e2e-9c93-1a9072795648)

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash PREFIX=\$\(out\)
mkdir -p /nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0/bin /nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0/share/man/man8
install -m 0755 vmtouch /nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0/bin/vmtouch
install -m 0644 vmtouch.8 /nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0/share/man/man8/vmtouch.8
post-installation fixup
gzipping man pages under /nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0/bin
patching script interpreter paths in /nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0
/nix/store/f5riypf4mq7jm5knyrlin0wqwnx43cbk-vmtouch-git-1.3.0
```
