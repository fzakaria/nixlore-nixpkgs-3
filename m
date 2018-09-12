From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.14.48 -> 0.14.50
Date: Wed, 12 Sep 2018 17:53:23 +0000
Message-ID: <46565.c420740028@nixpkgs.nixlore.dev>
In-Reply-To: <46565@nixpkgs.nixlore.dev>
References: <46565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46565#issuecomment-420740028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46565&attempt_id=5040626b-d7bf-42a8-acf3-4e5c8ef8c613)

Attempted: syncthing

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50
shrinking /nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50/bin/syncthing
gzipping man pages under /nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50/lib  /nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50/bin
patching script interpreter paths in /nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50
checking for references to /build in /nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50...
/nix/store/fs4g52nwr8sx9jar2bv3vml20mwirqn0-syncthing-0.14.50
```
