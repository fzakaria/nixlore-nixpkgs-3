From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-cacher-ng: 3.1 -> 3.2
Date: Tue, 25 Sep 2018 13:51:51 +0000
Message-ID: <47318.c424351544@nixpkgs.nixlore.dev>
In-Reply-To: <47318@nixpkgs.nixlore.dev>
References: <47318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47318#issuecomment-424351544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47318&attempt_id=dc38570b-0687-426d-9373-60c147df1c6f)

Attempted: apt-cacher-ng

Partial log (click to expand)
```
shrinking /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/lib/apt-cacher-ng/acngtool
shrinking /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/lib/apt-cacher-ng/in.acng
shrinking /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/sbin/apt-cacher-ng
gzipping man pages under /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/lib  /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/sbin
patching script interpreter paths in /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2
checking for references to /build in /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2...
moving /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/sbin/* to /nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2/bin
/nix/store/qigalhsrgp36hdrbagldyyjqad0l4cn3-apt-cacher-ng-3.2
```
