From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm_sensors: 3.4.0 -> 3.5.0
Date: Tue, 27 Nov 2018 16:21:22 +0000
Message-ID: <51117.c442120755@nixpkgs.nixlore.dev>
In-Reply-To: <51117@nixpkgs.nixlore.dev>
References: <51117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51117#issuecomment-442120755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51117&attempt_id=b4c22442-7b0a-4d7b-9601-77b15aa01886)

Attempted: lm_sensors

Partial log (click to expand)
```
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/lib  /nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/bin  /nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/sbin
patching script interpreter paths in /nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0
/nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/bin/sensors-conf-convert: interpreter directive changed from "/usr/bin/perl -w -pi.old" to "/nix/store/svqh993szsgi152vywx5ybyh1k22l5j1-perl-5.28.0/bin/perl -w -pi.old"
/nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/sbin/sensors-detect: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/svqh993szsgi152vywx5ybyh1k22l5j1-perl-5.28.0/bin/perl -w"
/nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/sbin/pwmconfig: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
/nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/sbin/fancontrol: interpreter directive changed from "/bin/bash" to "/nix/store/yal8k8rgbaj8p9vi08q1kh21ls0ndq95-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0...
moving /nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/sbin/* to /nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0/bin
/nix/store/wciicvfj1wfpdnb6f8f0qb9vfd9h8kxh-lm-sensors-3.5.0
```
