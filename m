From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doom-bcc-git: init at 2018.01.04
Date: Sun, 04 Feb 2018 01:28:55 +0000
Message-ID: <34572.c362872110@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572#issuecomment-362872110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34572&attempt_id=b37cab6c-995e-4f3f-b713-b47ab15ccde1)

Partial log (click to expand)
```
'lib/zcommon/master.bcs' -> '/nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/zcommon/master.bcs'
'lib/zcommon/zandronum.bcs' -> '/nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/lib/bcc/zcommon/zandronum.bcs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04
shrinking /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/bin/bcc
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/lib  /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04/bin 
patching script interpreter paths in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04
checking for references to /tmp/nix-build-doom-bcc-git-0.8.0.2018.01.04.drv-0 in /nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04...
/nix/store/k1sa61yqm5pxwyfqz36q9ssc6vfasc57-doom-bcc-git-0.8.0.2018.01.04
```
