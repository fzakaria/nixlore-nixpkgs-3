From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doom-bcc-git: init at 2018.01.04
Date: Sun, 04 Feb 2018 10:57:45 +0000
Message-ID: <34572.c362898263@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572#issuecomment-362898263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34572&attempt_id=9c15f51c-6583-4460-867c-60a11a57fe67)

Partial log (click to expand)
```
'lib/acs/zcommon_acc' -> '/nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/acs/zcommon_acc'
'lib/acs/zcommon_acc/README.txt' -> '/nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/acs/zcommon_acc/README.txt'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04
shrinking /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/bin/bcc
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/lib  /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/bin 
patching script interpreter paths in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04
checking for references to /tmp/nix-build-doom-bcc-git-0.8.0.2018.01.04.drv-0 in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04...
/nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04
```
