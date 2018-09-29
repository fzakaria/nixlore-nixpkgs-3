From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsecurelock: add extra derivation parameter and NixOS module
Date: Sat, 29 Sep 2018 06:01:18 +0000
Message-ID: <47263.c425619022@nixpkgs.nixlore.dev>
In-Reply-To: <47263@nixpkgs.nixlore.dev>
References: <47263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47263#issuecomment-425619022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47263&attempt_id=b512da74-a25e-4c9a-b7e3-3c73cb7e1ed5)

Attempted: xsecurelock

Partial log (click to expand)
```
shrinking /nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1/bin/xsecurelock
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1/libexec  /nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1/bin
patching script interpreter paths in /nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1
/nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1/libexec/xsecurelock/auth_htpasswd: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1/libexec/xsecurelock/saver_xscreensaver: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1/libexec/xsecurelock/auth_pamtester: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1/libexec/xsecurelock/saver_blank: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1...
/nix/store/jhyms4r5yaf90478zrpbd8xgkx01837a-xsecurelock-1.1
```
