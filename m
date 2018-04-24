From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima-ecl: Disable more failing tests
Date: Tue, 24 Apr 2018 12:34:41 +0000
Message-ID: <39403.c383913835@nixpkgs.nixlore.dev>
In-Reply-To: <39403@nixpkgs.nixlore.dev>
References: <39403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39403#issuecomment-383913835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39403&attempt_id=5a146e5d-39ea-4f6b-a5a2-71316e75747f)

Attempted: maxima-ecl

Partial log (click to expand)
```
gzipping man pages under /nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/lib  /nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/libexec  /nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0
/nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0...
/nix/store/58f2w4chb8y1znqr6df052vr9vwvcyrp-maxima-5.41.0
```
