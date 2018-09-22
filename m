From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: 1.0 -> 1.1
Date: Sat, 22 Sep 2018 21:19:09 +0000
Message-ID: <47190.c423774200@nixpkgs.nixlore.dev>
In-Reply-To: <47190@nixpkgs.nixlore.dev>
References: <47190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47190#issuecomment-423774200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47190&attempt_id=8836b72b-07dd-4be6-8079-93916b0a0104)

Attempted: xsecurelock

Partial log (click to expand)
```
shrinking /nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1/bin/xsecurelock
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1/libexec  /nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1/bin
patching script interpreter paths in /nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1
/nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1/libexec/xsecurelock/saver_xscreensaver: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1/libexec/xsecurelock/auth_pamtester: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1/libexec/xsecurelock/auth_htpasswd: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1/libexec/xsecurelock/saver_blank: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1...
/nix/store/bwcs9xj31jvz13gnjmjzi2navwbv572v-xsecurelock-1.1
```
