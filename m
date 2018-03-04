From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: 1.9.3 -> 1.9.4
Date: Sun, 04 Mar 2018 14:02:50 +0000
Message-ID: <36290.c370231561@nixpkgs.nixlore.dev>
In-Reply-To: <36290@nixpkgs.nixlore.dev>
References: <36290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36290#issuecomment-370231561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36290&attempt_id=98252356-2ecf-42dd-b392-42c2d142c6b5)

Partial log (click to expand)
```
shrinking /nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4/bin/pgpring
shrinking /nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4/bin/pgpewrap
gzipping man pages under /nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4/bin 
patching script interpreter paths in /nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4
/nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4/bin/flea: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4/bin/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w"
/nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4/bin/muttbug: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-mutt-1.9.4.drv-0 in /nix/store/8lih6w1zdsd6ha7xzp615ggaa77lj6js-mutt-1.9.4...
```
