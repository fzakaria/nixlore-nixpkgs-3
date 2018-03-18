From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Jetbrains update
Date: Sun, 18 Mar 2018 19:08:59 +0000
Message-ID: <37328.c374034726@nixpkgs.nixlore.dev>
In-Reply-To: <37328@nixpkgs.nixlore.dev>
References: <37328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37328#issuecomment-374034726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37328&attempt_id=b296d567-f425-4a9f-8da3-dabe66bfeb5f)

Attempted: jetbrains.idea-community, jetbrains.pycharm-community

The following builds were skipped because they don't evaluate on x86_64-linux: jetbrains.datagrip, jetbrains.goland, jetbrains.idea-ultimate, jetbrains.phpstorm, jetbrains.pycharm-professional, jetbrains.ruby-mine, jetbrains.webstorm

Partial log (click to expand)
```
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/idea-community-2017.3.5/jre64/bin/rmid
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/idea-community-2017.3.5/jre64/bin/rmiregistry
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/idea-community-2017.3.5/jre64/bin/servertool
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/idea-community-2017.3.5/jre64/bin/tnameserv
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/idea-community-2017.3.5/jre64/bin/unpack200
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/libexec/idea-community-2017.3.5/fsnotifier
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/libexec/idea-community-2017.3.5/fsnotifier-arm
shrinking /nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5/libexec/idea-community-2017.3.5/fsnotifier64
/nix/store/8p5zg1jx1590xb39x8kmb5jlph231w8d-idea-community-2017.3.5
/nix/store/qmqh70dxms7azkwkqc0zm6nm4w8d1ydr-pycharm-community-2017.3.4
```
