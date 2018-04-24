From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima-ecl: Disable failing tests
Date: Tue, 24 Apr 2018 11:34:03 +0000
Message-ID: <39398.c383898685@nixpkgs.nixlore.dev>
In-Reply-To: <39398@nixpkgs.nixlore.dev>
References: <39398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39398#issuecomment-383898685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39398&attempt_id=9ade5a8b-c1cd-4118-9e07-323a88489d22)

Attempted: maxima-ecl

Partial log (click to expand)
```
gzipping man pages under /nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/lib  /nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/libexec  /nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0
/nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0...
/nix/store/r9pb1sbbvx2726hc8pd62zkwllpkjqwa-maxima-5.41.0
```
