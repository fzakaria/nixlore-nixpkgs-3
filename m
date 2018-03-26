From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: 20180223 -> 20180323
Date: Mon, 26 Mar 2018 01:55:59 +0000
Message-ID: <37833.c376024927@nixpkgs.nixlore.dev>
In-Reply-To: <37833@nixpkgs.nixlore.dev>
References: <37833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37833#issuecomment-376024927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37833&attempt_id=5c7cde24-c92f-4312-b096-78bce404979c)

Attempted: neomutt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/libexec  /nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/bin
patching script interpreter paths in /nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323
/nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/share/doc/neomutt/keybase/decrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/share/doc/neomutt/keybase/install.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/share/doc/neomutt/keybase/pgpdecrypt.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/share/doc/neomutt/keybase/pgpverify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/share/doc/neomutt/keybase/verify.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323/libexec/neomutt/smime_keys: interpreter directive changed from " /usr/bin/perl -w" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323...
/nix/store/fznjp6nlh84knadpczkbqv3fm8rhxy7l-neomutt-20180323
```
