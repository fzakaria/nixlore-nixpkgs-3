From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm-unstable: init at 2018-03-31
Date: Wed, 14 Nov 2018 11:14:05 +0000
Message-ID: <49770.c438626993@nixpkgs.nixlore.dev>
In-Reply-To: <49770@nixpkgs.nixlore.dev>
References: <49770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49770#issuecomment-438626993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49770&attempt_id=9faa3a77-1042-4cb2-994e-39c6a5ade938)

Attempted: dvtm

Partial log (click to expand)
```
installing terminfo description
2 entries written to /nix/store/2zwzzs2h16yr8h75kqdsvx5gwpgxnfnm-dvtm-master/share/terminfo
post-installation fixup
gzipping man pages under /nix/store/2zwzzs2h16yr8h75kqdsvx5gwpgxnfnm-dvtm-master/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zwzzs2h16yr8h75kqdsvx5gwpgxnfnm-dvtm-master/bin
patching script interpreter paths in /nix/store/2zwzzs2h16yr8h75kqdsvx5gwpgxnfnm-dvtm-master
/nix/store/2zwzzs2h16yr8h75kqdsvx5gwpgxnfnm-dvtm-master/bin/dvtm-pager: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/2zwzzs2h16yr8h75kqdsvx5gwpgxnfnm-dvtm-master/bin/dvtm-status: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/2zwzzs2h16yr8h75kqdsvx5gwpgxnfnm-dvtm-master
```
