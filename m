From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enlightenment: 0.22.3 -> 0.22.4
Date: Thu, 30 Aug 2018 17:28:53 +0000
Message-ID: <45788.c417401569@nixpkgs.nixlore.dev>
In-Reply-To: <45788@nixpkgs.nixlore.dev>
References: <45788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45788#issuecomment-417401569
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45788&attempt_id=f52014f6-6834-4615-86f6-4a2d44327e61)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
shrinking /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4/bin/enlightenment_filemanager
shrinking /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4/bin/enlightenment_start
shrinking /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4/bin/enlightenment_imc
shrinking /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4/bin/enlightenment
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4/lib  /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4/bin
patching script interpreter paths in /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4
/nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4...
/nix/store/4w1gb35v1v1hpf2j5sdby2lzrlbz0qzi-enlightenment-0.22.4
```
