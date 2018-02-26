From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avro-c: init at 1.8.2
Date: Mon, 26 Feb 2018 22:29:57 +0000
Message-ID: <35658.c368674151@nixpkgs.nixlore.dev>
In-Reply-To: <35658@nixpkgs.nixlore.dev>
References: <35658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35658#issuecomment-368674151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35658&attempt_id=bbdcd1ab-7234-400f-bd4c-938a23ea4c75)

Partial log (click to expand)
```
shrinking /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2/bin/avromod
shrinking /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2/bin/avropipe
shrinking /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2/bin/avroappend
shrinking /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2/bin/avrocat
shrinking /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2/lib/libavro.so.23.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2/lib  /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2/bin
patching script interpreter paths in /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2
checking for references to /build in /nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2...
/nix/store/gfg6i3hxdpwlak1mkfj8p6f6m22p9h5y-avro-c-1.8.2
```
