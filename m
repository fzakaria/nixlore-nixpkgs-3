From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: Use official release tarballs, fix version.
Date: Thu, 26 Apr 2018 15:15:45 +0000
Message-ID: <39556.c384678795@nixpkgs.nixlore.dev>
In-Reply-To: <39556@nixpkgs.nixlore.dev>
References: <39556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39556#issuecomment-384678795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39556&attempt_id=84b47670-2dee-4897-bbf2-8dbb1205bbbe)

Attempted: procps-ng

Partial log (click to expand)
```
cannot build derivation '/nix/store/3cjxnhpgk2j1jrm8kjrrasdr7q57flpn-xcbuild-wrapper-0.1.2-pre.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/kqd1bgiq9l741j2aws9ipg50wsh3yw5y-developer_cmds-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qa1ilg0ip1ix3rjp2rv5nz7580g1w2a0-libutil-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/g4583f74f84pvyda1dpjd3bsjdh2lys2-Librpcsvc-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dhb79qbz6dd0dr7vyw43gsfhq1axzh4b-top-osx-10.11.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/w1mcdflbs6k04gsq02n21106jwysdrf6-system_cmds-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/s0lmzgg4qzqncswskvwbm2h1g5bdy1xj-top.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/b8wvgczd67i3sqkvqiy0p8441yac0423-sysctl.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qgwprmicg3mchw94ynrdizrahxfwqmb0-procps-compat.drv': 6 dependencies couldn't be built
error: build of '/nix/store/qgwprmicg3mchw94ynrdizrahxfwqmb0-procps-compat.drv' failed
```
