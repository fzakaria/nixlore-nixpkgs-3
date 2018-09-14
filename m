From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Fri, 14 Sep 2018 19:05:35 +0000
Message-ID: <46669.c421455403@nixpkgs.nixlore.dev>
In-Reply-To: <46669@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#issuecomment-421455403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46669&attempt_id=eff50af1-8c41-45a5-9164-8a6c807dcf8e)

Attempted: findutils

Partial log (click to expand)
```
shrinking /nix/store/7pvrvimvn8jd3zmcvs6cpsayfnbky422-findutils-4.6.0/bin/xargs
shrinking /nix/store/7pvrvimvn8jd3zmcvs6cpsayfnbky422-findutils-4.6.0/bin/find
gzipping man pages under /nix/store/7pvrvimvn8jd3zmcvs6cpsayfnbky422-findutils-4.6.0/share/man/
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pvrvimvn8jd3zmcvs6cpsayfnbky422-findutils-4.6.0/libexec  /nix/store/7pvrvimvn8jd3zmcvs6cpsayfnbky422-findutils-4.6.0/bin
checking for references to /build in /nix/store/7pvrvimvn8jd3zmcvs6cpsayfnbky422-findutils-4.6.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/sfvmbz4zfpi442xdph8iywckbwg3vp89-findutils-4.6.0-info
strip is /nix/store/8zbl35kgg8v7gircl3pvy9027vslll1q-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/sfvmbz4zfpi442xdph8iywckbwg3vp89-findutils-4.6.0-info...
/nix/store/7pvrvimvn8jd3zmcvs6cpsayfnbky422-findutils-4.6.0
```
