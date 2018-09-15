From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: 0.1.8 -> 0.1.9
Date: Sat, 15 Sep 2018 19:13:29 +0000
Message-ID: <46714.c421619308@nixpkgs.nixlore.dev>
In-Reply-To: <46714@nixpkgs.nixlore.dev>
References: <46714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46714#issuecomment-421619308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46714&attempt_id=422ec6f2-1c69-41d0-a8ea-a5f6a04d0d8e)

Attempted: tectonic

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 2m 29.04s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vsayc0hz87bikgd4ah1pkkh593kiw0ks-tectonic-0.1.9
shrinking /nix/store/vsayc0hz87bikgd4ah1pkkh593kiw0ks-tectonic-0.1.9/bin/tectonic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsayc0hz87bikgd4ah1pkkh593kiw0ks-tectonic-0.1.9/bin
patching script interpreter paths in /nix/store/vsayc0hz87bikgd4ah1pkkh593kiw0ks-tectonic-0.1.9
checking for references to /build in /nix/store/vsayc0hz87bikgd4ah1pkkh593kiw0ks-tectonic-0.1.9...
/nix/store/vsayc0hz87bikgd4ah1pkkh593kiw0ks-tectonic-0.1.9
```
