From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsecurelock: git-2018-07-10 -> 1.0
Date: Mon, 13 Aug 2018 23:02:01 +0000
Message-ID: <44998.c412694402@nixpkgs.nixlore.dev>
In-Reply-To: <44998@nixpkgs.nixlore.dev>
References: <44998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44998#issuecomment-412694402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44998&attempt_id=1ccd1802-8988-40c0-80cb-44b0fdec7c98)

Attempted: xsecurelock

Partial log (click to expand)
```
shrinking /nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0/bin/xsecurelock
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0/libexec  /nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0/bin
patching script interpreter paths in /nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0
/nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0/libexec/xsecurelock/auth_pamtester: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0/libexec/xsecurelock/auth_htpasswd: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0/libexec/xsecurelock/saver_blank: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0/libexec/xsecurelock/saver_xscreensaver: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0...
/nix/store/nhfi3dni5rzxvid5sp5h7c624h4nm6jk-xsecurelock-1.0
```
