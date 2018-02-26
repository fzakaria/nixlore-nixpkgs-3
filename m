From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: fix smime_keys openssl path, closes #35654
Date: Mon, 26 Feb 2018 22:44:26 +0000
Message-ID: <35656.c368677960@nixpkgs.nixlore.dev>
In-Reply-To: <35656@nixpkgs.nixlore.dev>
References: <35656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35656#issuecomment-368677960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35656&attempt_id=2161f0b3-f8b9-4ed0-8982-5d088098beaa)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/libexec  /nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/bin 
patching script interpreter paths in /nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223
/nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl -w"
/nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-neomutt-20180223.drv-0 in /nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223...
/nix/store/0qy1sx8s9pbmgvhm083ndxssx1vp8lb7-neomutt-20180223
```
