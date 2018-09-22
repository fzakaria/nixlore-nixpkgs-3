From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: 1.0 -> 1.1
Date: Sat, 22 Sep 2018 21:19:08 +0000
Message-ID: <47190.c423774199@nixpkgs.nixlore.dev>
In-Reply-To: <47190@nixpkgs.nixlore.dev>
References: <47190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47190#issuecomment-423774199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47190&attempt_id=111413c4-bb17-4fc7-a8ba-a821f2e56a21)

Attempted: xsecurelock

Partial log (click to expand)
```
shrinking /nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1/bin/xsecurelock
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1/libexec  /nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1/bin
patching script interpreter paths in /nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1
/nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1/libexec/xsecurelock/auth_pamtester: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1/libexec/xsecurelock/auth_htpasswd: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1/libexec/xsecurelock/saver_xscreensaver: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1/libexec/xsecurelock/saver_blank: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1...
/nix/store/g9zmbbg7d4xd2gq2755zqkdd5ymvmiw5-xsecurelock-1.1
```
