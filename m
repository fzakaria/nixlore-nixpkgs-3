From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: (??) -> v1.12, cleanup
Date: Wed, 19 Sep 2018 19:58:45 +0000
Message-ID: <46913.c422937965@nixpkgs.nixlore.dev>
In-Reply-To: <46913@nixpkgs.nixlore.dev>
References: <46913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46913#issuecomment-422937965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46913&attempt_id=2b4df40d-2cff-4cc0-96b5-2374e4111234)

Attempted: pahole

Partial log (click to expand)
```
shrinking /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12/bin/pahole
shrinking /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12/bin/dtagnames
shrinking /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12/bin/ctracer
shrinking /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12/bin/codiff
gzipping man pages under /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12/lib  /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12/bin
patching script interpreter paths in /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12
checking for references to /build in /nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12...
/nix/store/p50wqnkprpwvh53nkpd0nqnlw1hbswmb-pahole-1.12
```
