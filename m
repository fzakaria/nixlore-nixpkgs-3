From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180622 -> 20180716
Date: Wed, 18 Jul 2018 17:08:25 +0000
Message-ID: <43747.c406005499@nixpkgs.nixlore.dev>
In-Reply-To: <43747@nixpkgs.nixlore.dev>
References: <43747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43747#issuecomment-406005499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43747&attempt_id=ea6f40b6-225d-4264-9094-916be6c99dd1)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/libexec  /nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/bin
patching script interpreter paths in /nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716
/nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/pngyllkbhkjvbkmwg1k6nhf1mx9775w6-perl-5.24.4/bin/perl -w"
/nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716...
/nix/store/rp47gixpvcxf23klg94a060xwlnlpwdv-neomutt-20180716
```
