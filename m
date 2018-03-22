From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various cleanups of meson projects
Date: Thu, 22 Mar 2018 09:34:33 +0000
Message-ID: <37613.c375233677@nixpkgs.nixlore.dev>
In-Reply-To: <37613@nixpkgs.nixlore.dev>
References: <37613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37613#issuecomment-375233677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37613&attempt_id=281670ed-0d0b-40cf-bff5-659cf3dfc8a1)

Attempted: colord, dbus-broker, deja-dup, gnome3.libgee, pipewire, spice-gtk

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zj2vh23nwvnwp4nl6p7w5rvmb6cgf7z4-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/zj2vh23nwvnwp4nl6p7w5rvmb6cgf7z4-spice-gtk-0.34-dev
checking for references to /build in /nix/store/zj2vh23nwvnwp4nl6p7w5rvmb6cgf7z4-spice-gtk-0.34-dev...
/nix/store/hpjdrxh45zk8zmx7n51s64cv76bdbgrj-colord-1.4.2
/nix/store/aww94j34jra4gh8psm0y19n8vhqd5y4f-dbus-broker-11
/nix/store/5rxd6zm4rkvsb19mklnl5djyvgb9sf93-deja-dup-36.3
/nix/store/z2wxycxp8dq6hn7dzp2mrh9n6jpl74j3-libgee-0.20.1
/nix/store/4vpvswhb4d515qfzlc598k0jh3np035f-pipewire-0.1.9
/nix/store/wyfi7zhzm8bfm3iypa5fisjj9gx6p1fb-spice-gtk-0.34
```
