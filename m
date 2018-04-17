From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.38 -> 5.39
Date: Tue, 17 Apr 2018 01:59:28 +0000
Message-ID: <39032.c381805299@nixpkgs.nixlore.dev>
In-Reply-To: <39032@nixpkgs.nixlore.dev>
References: <39032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39032#issuecomment-381805299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39032&attempt_id=a77df3cf-066a-4ed6-956b-ca330e671954)

Attempted: xscreensaver

Partial log (click to expand)
```
shrinking /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39/libexec/xscreensaver/bouboule
shrinking /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39/libexec/xscreensaver/blitspin
shrinking /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39/libexec/xscreensaver/attraction
gzipping man pages under /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39/libexec  /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39/bin
patching script interpreter paths in /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39
/nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39/libexec/xscreensaver/ljlatest: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39...
/nix/store/wff7q4as9jw263hyb0fawib3103n6xjg-xscreensaver-5.39
```
