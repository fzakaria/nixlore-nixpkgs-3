From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin-mutter: init at 3.20.34
Date: Fri, 07 Sep 2018 13:49:25 +0000
Message-ID: <46315.c419445285@nixpkgs.nixlore.dev>
In-Reply-To: <46315@nixpkgs.nixlore.dev>
References: <46315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46315#issuecomment-419445285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46315&attempt_id=39418e77-3ec5-4fef-a4bf-ef614b071a29)

Attempted: cogl, clutter, deepin.deepin-mutter

Partial log (click to expand)
```
shrinking /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34/libexec/mutter-restart-helper
shrinking /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34/bin/deepin-mutter
gzipping man pages under /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34/lib  /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34/libexec  /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34/bin
patching script interpreter paths in /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34
checking for references to /build in /nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34...
/nix/store/2809klkva437rl2ph1xdzsm2i3qvc3jp-cogl-1.22.2
/nix/store/w4i7nq4bcvfz3wm1pqv4lj7k4lafijqp-clutter-1.26.2
/nix/store/smy9pj2m79gc087knhv62bk4nvak0ayl-deepin-mutter-3.20.34
```
