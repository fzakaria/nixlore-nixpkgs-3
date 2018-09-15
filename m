From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Sat, 15 Sep 2018 19:00:01 +0000
Message-ID: <46669.c421617200@nixpkgs.nixlore.dev>
In-Reply-To: <46669@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#issuecomment-421617200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46669&attempt_id=526523ca-cb92-4061-a57e-dc1b4a3514f9)

Attempted: findutils

Partial log (click to expand)
```
shrinking /nix/store/rwdpcb15h2hc2ar3a8jw21ipyzwahkl3-findutils-4.6.0/bin/locate
shrinking /nix/store/rwdpcb15h2hc2ar3a8jw21ipyzwahkl3-findutils-4.6.0/bin/find
shrinking /nix/store/rwdpcb15h2hc2ar3a8jw21ipyzwahkl3-findutils-4.6.0/bin/xargs
gzipping man pages under /nix/store/rwdpcb15h2hc2ar3a8jw21ipyzwahkl3-findutils-4.6.0/share/man/
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwdpcb15h2hc2ar3a8jw21ipyzwahkl3-findutils-4.6.0/libexec  /nix/store/rwdpcb15h2hc2ar3a8jw21ipyzwahkl3-findutils-4.6.0/bin
checking for references to /build in /nix/store/rwdpcb15h2hc2ar3a8jw21ipyzwahkl3-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/v42vbj0czq954a86717xnnmk18rjisy7-findutils-4.6.0-info
strip is /nix/store/n9acaakxahkv1q3av11l93p7rgd4xqsf-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/v42vbj0czq954a86717xnnmk18rjisy7-findutils-4.6.0-info...
```
