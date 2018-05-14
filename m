From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180323 -> 20180512
Date: Mon, 14 May 2018 08:03:57 +0000
Message-ID: <40476.c388730969@nixpkgs.nixlore.dev>
In-Reply-To: <40476@nixpkgs.nixlore.dev>
References: <40476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40476#issuecomment-388730969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40476&attempt_id=8d028b74-aaf2-4eb7-afe0-7b544ea1174f)

Attempted: neomutt

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/libexec  /nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/bin
patching script interpreter paths in /nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512
/nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/lizm7q36j5sf5524bw9gsykflv9i2l7z-perl-5.24.3/bin/perl -w"
/nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/rgfr3c9bs8rx71hl94j796splj07pjy0-neomutt-20180512
```
