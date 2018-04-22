From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tox: libtoxcore and assorted tox client updates
Date: Sun, 22 Apr 2018 14:41:42 +0000
Message-ID: <39147.c383386358@nixpkgs.nixlore.dev>
In-Reply-To: <39147@nixpkgs.nixlore.dev>
References: <39147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39147#issuecomment-383386358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39147&attempt_id=72aaf1f9-3819-421a-a79f-04ab6adc1c28)

Attempted: toxvpn, toxic, qtox, ratox, libtoxcore

The following builds were skipped because they don't evaluate on x86_64-linux: utox

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rbip69b29rd1lzn2r5g0kc99fp4win30-qtox-1.15.0/bin
patching script interpreter paths in /nix/store/rbip69b29rd1lzn2r5g0kc99fp4win30-qtox-1.15.0
checking for references to /build in /nix/store/rbip69b29rd1lzn2r5g0kc99fp4win30-qtox-1.15.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/89mnad7x7bzcl5lbhigrf27bx80zmcig-toxvpn-2018-04-17
/nix/store/8qb3ghgj9dhbf85vikpd20xwrqwc7dxd-toxic-0.8.2
/nix/store/rbip69b29rd1lzn2r5g0kc99fp4win30-qtox-1.15.0
/nix/store/f5faiqzd2bxnakgyd1nqicyci433jfn4-ratox-0.4.20180303
/nix/store/xx0cddp4v9cs3c5yzd8vnj79dmnr445d-libtoxcore-0.2.2
```
